import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:math' as math;

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqlcipher_flutter_libs/sqlcipher_flutter_libs.dart';
import 'package:sqlite3/open.dart';
import 'package:sqlite3/sqlite3.dart' as sql;

import '../../features/companion/companion_logic.dart';
import '../../features/companion/daily_missions_logic.dart';
import '../../features/medications/medication_logic.dart';
import '../../features/pacing/pacing_logic.dart';
import '../../features/symptoms/morning_checkin_logic.dart';
import '../security/security_service.dart';
import 'tables.dart';

part 'app_database.g.dart';

/// Aggregated snapshot of clinical data for Neurologist Visit Prep PDF export.
class VisitPrepSnapshot {
  const VisitPrepSnapshot({
    required this.profile,
    required this.medications,
    required this.medLogs,
    required this.checkIns,
    required this.flares,
    required this.exerciseLogs,
    required this.cognitiveTests,
    required this.mfisCheckIns,
    required this.moodScreenings,
  });

  final HealthProfile profile;
  final List<Medication> medications;
  final List<MedicationLog> medLogs;
  final List<SymptomCheckIn> checkIns;
  final List<FlareLog> flares;
  final List<ExerciseLog> exerciseLogs;
  final List<CognitiveTest> cognitiveTests;
  final List<MfisCheckIn> mfisCheckIns;
  final List<MoodScreening> moodScreenings;
}

@DriftDatabase(
  tables: [
    HealthProfiles,
    CareTeamMembers,
    Medications,
    MedicationLogs,
    SymptomCheckIns,
    FlareLogs,
    PacingLogs,
    HeatSettings,
    VaultDocuments,
    Appointments,
    PersonalResources,
    ExerciseLogs,
    CognitiveTests,
    CompanionProfiles,
    PacingTasks,
    MfisCheckIns,
    DailyMissions,
    MorningCheckIns,
    MoodScreenings,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  /// Opens the encrypted SQLCipher database on device and verifies cipher activation.
  static Future<AppDatabase> openEncrypted(String encryptionKey) async {
    _validateEncryptionKey(encryptionKey);
    final dbFile = await _encryptedDatabaseFile();
    final executor = NativeDatabase.createInBackground(
      dbFile,
      isolateSetup: _loadSqlCipher,
      setup: (rawDb) {
        _configureEncryption(rawDb, encryptionKey);
        rawDb.execute('PRAGMA cipher_memory_security = ON;');
        rawDb.execute('PRAGMA secure_delete = ON;');
        rawDb.execute('PRAGMA temp_store = MEMORY;');
        rawDb.execute('PRAGMA foreign_keys = ON;');
      },
    );
    final db = AppDatabase(executor);
    try {
      await db.ensureDefaults();
      return db;
    } catch (_) {
      await db.close();
      rethrow;
    }
  }

  static Future<File> _encryptedDatabaseFile() async {
    final dir = await getApplicationDocumentsDirectory();
    return File(p.join(dir.path, 'ms_companion_encrypted.sqlite'));
  }

  static void _loadSqlCipher() {
    if (Platform.isAndroid) {
      open.overrideFor(OperatingSystem.android, openCipherOnAndroid);
    }
  }

  static void _validateEncryptionKey(String key) {
    if (!SecurityService.isValidHexKey(key)) {
      throw ArgumentError('Database encryption key must be 64 hex characters.');
    }
  }

  static void _configureEncryption(sql.Database db, String key) {
    final cipherRows = db.select('PRAGMA cipher_version;');
    final version = cipherRows.isEmpty
        ? ''
        : cipherRows.first.values.first?.toString().trim() ?? '';
    if (version.isEmpty) {
      throw StateError('SQLCipher unavailable; refusing plaintext storage.');
    }
    db.execute("PRAGMA key = '$key';");
    db.execute('PRAGMA cipher_compatibility = 4;');
  }

  /// Tests a candidate key on a separate read-only SQLCipher connection.
  static Future<bool> acceptsEncryptionKey(String key) async {
    _validateEncryptionKey(key);
    final path = (await _encryptedDatabaseFile()).path;
    return Isolate.run(() {
      _loadSqlCipher();
      final db = sql.sqlite3.open(path, mode: sql.OpenMode.readOnly);
      try {
        _configureEncryption(db, key);
        db.select('SELECT count(*) FROM sqlite_master;');
        return true;
      } on sql.SqliteException catch (error) {
        // SQLCipher reports SQLITE_NOTADB for an incorrect key.
        if (error.resultCode == 26) return false;
        rethrow;
      } finally {
        db.dispose();
      }
    });
  }

  /// Rotates the live SQLCipher encryption key via PRAGMA rekey.
  Future<void> rekeyDatabase(String newHexKey) async {
    _validateEncryptionKey(newHexKey);
    await customStatement("PRAGMA rekey = '$newHexKey';");
  }

  /// In-memory database for unit tests.
  factory AppDatabase.inMemory() {
    return AppDatabase(NativeDatabase.memory());
  }

  @override
  int get schemaVersion => 15;

  static const List<String> _indexStatements = [
    'CREATE INDEX IF NOT EXISTS idx_symptom_check_ins_date ON symptom_check_ins (date DESC)',
    'CREATE INDEX IF NOT EXISTS idx_medication_logs_med_logged ON medication_logs (medication_id, logged_at DESC)',
    'CREATE INDEX IF NOT EXISTS idx_medication_logs_logged ON medication_logs (logged_at DESC)',
    'CREATE UNIQUE INDEX IF NOT EXISTS idx_pacing_logs_date ON pacing_logs (date)',
    'CREATE INDEX IF NOT EXISTS idx_pacing_tasks_date ON pacing_tasks (date)',
    'CREATE INDEX IF NOT EXISTS idx_daily_missions_date_slot ON daily_missions (date_key, slot_index)',
    'CREATE INDEX IF NOT EXISTS idx_morning_check_ins_date_key ON morning_check_ins (date_key)',
    'CREATE INDEX IF NOT EXISTS idx_exercise_logs_completed ON exercise_logs (completed_at DESC)',
    'CREATE INDEX IF NOT EXISTS idx_cognitive_tests_completed ON cognitive_tests (completed_at DESC)',
    'CREATE INDEX IF NOT EXISTS idx_mfis_check_ins_completed ON mfis_check_ins (completed_at DESC)',
    'CREATE INDEX IF NOT EXISTS idx_mood_screenings_completed ON mood_screenings (completed_at DESC)',
  ];

  static ({DateTime start, DateTime end}) _dayBounds(DateTime now) {
    final start = DateTime(now.year, now.month, now.day);
    return (start: start, end: DateTime(now.year, now.month, now.day + 1));
  }

  @override
  MigrationStrategy get migration => MigrationStrategy(
        beforeOpen: (details) async {
          for (final sql in _indexStatements) {
            await customStatement(sql);
          }
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.addColumn(medications, medications.remainingAmount);
            await m.addColumn(medications, medications.refillThreshold);
          }
          if (from < 3) {
            await m.createTable(exerciseLogs);
          }
          if (from < 4) {
            await m.createTable(cognitiveTests);
          }
          if (from < 5) {
            await m.createTable(companionProfiles);
          }
          if (from < 6) {
            await m.createTable(pacingTasks);
            await m.createTable(mfisCheckIns);
          }
          if (from < 7) {
            await m.addColumn(
                companionProfiles, companionProfiles.dailyPetXpEarned);
            await m.addColumn(
                companionProfiles, companionProfiles.lastPetXpDate);
          }
          if (from < 8) {
            await m.addColumn(companionProfiles, companionProfiles.petColor);
            await m.addColumn(companionProfiles, companionProfiles.petHat);
            await m.addColumn(companionProfiles, companionProfiles.petGlasses);
            await m.addColumn(
                companionProfiles, companionProfiles.petAccessory);
            await m.addColumn(companionProfiles, companionProfiles.petBackdrop);
          }
          if (from < 9) {
            await m.createTable(dailyMissions);
            await m.addColumn(companionProfiles,
                companionProfiles.weeklyMissionRerollsUsed);
            await m.addColumn(
                companionProfiles, companionProfiles.lastMissionRerollWeek);
          }
          if (from < 10) {
            await m.createTable(morningCheckIns);
            await m.addColumn(dailyMissions, dailyMissions.customTitle);
            await m.addColumn(dailyMissions, dailyMissions.customBenefit);
          }
          if (from < 11) {
            await m.addColumn(pacingTasks, pacingTasks.priority);
            await m.addColumn(symptomCheckIns, symptomCheckIns.helpersJson);
            await m.addColumn(symptomCheckIns, symptomCheckIns.barriersJson);
          }
          if (from < 12) {
            await m.addColumn(
                companionProfiles, companionProfiles.dailyCozySleepCount);
            await m.addColumn(
                companionProfiles, companionProfiles.lastCozySleepDate);
            await m.addColumn(
                companionProfiles, companionProfiles.lastCozySleepAt);
          }
          if (from < 13) {
            await m.addColumn(
                companionProfiles, companionProfiles.dailySideQuestXpEarned);
            await m.addColumn(
                companionProfiles, companionProfiles.dailySideQuestTreatsEarned);
            await m.addColumn(
                companionProfiles, companionProfiles.lastSideQuestDate);
          }
          if (from < 14) {
            await m.createTable(moodScreenings);
          }
          if (from < 15) {
            await transaction(() async {
              // Preserve the highest recorded counters in duplicate snapshots.
              await customStatement("""
                  UPDATE pacing_logs
                  SET spoons_used = (
                    SELECT MAX(other.spoons_used) FROM pacing_logs other
                    WHERE other.date = pacing_logs.date
                  ), hydration_ml = (
                    SELECT MAX(other.hydration_ml) FROM pacing_logs other
                    WHERE other.date = pacing_logs.date
                  )
                  WHERE id IN (
                    SELECT MIN(id) FROM pacing_logs GROUP BY date HAVING COUNT(*) > 1
                  )
                """);
              await customStatement("""
                  DELETE FROM pacing_logs
                  WHERE id NOT IN (SELECT MIN(id) FROM pacing_logs GROUP BY date)
                """);
              await customStatement('DROP INDEX IF EXISTS idx_pacing_logs_date');
            });
          }
        },
      );

  /// Ensures singleton rows exist for HealthProfile, HeatSettings, and CompanionProfile.
  Future<void> ensureDefaults() async {
    final profiles = await select(healthProfiles).get();
    if (profiles.isEmpty) {
      await into(healthProfiles).insert(const HealthProfilesCompanion());
    }
    final heat = await select(heatSettings).get();
    if (heat.isEmpty) {
      await into(heatSettings).insert(const HeatSettingsCompanion());
    }
    final companion = await select(companionProfiles).get();
    if (companion.isEmpty) {
      await into(companionProfiles).insert(const CompanionProfilesCompanion());
    }
  }

  // --- Profile & Care Team ---
  Stream<HealthProfile> watchProfile() =>
      select(healthProfiles).watchSingle();

  Future<HealthProfile> getProfile() =>
      select(healthProfiles).getSingle();

  Future<void> updateProfile(HealthProfilesCompanion entry) async {
    final existing = await getProfile();
    await (update(healthProfiles)..where((t) => t.id.equals(existing.id)))
        .write(entry);
  }

  Stream<List<CareTeamMember>> watchCareTeam() =>
      select(careTeamMembers).watch();

  Future<int> addCareTeamMember(CareTeamMembersCompanion entry) =>
      into(careTeamMembers).insert(entry);

  Future<int> deleteCareTeamMember(int id) =>
      (delete(careTeamMembers)..where((t) => t.id.equals(id))).go();

  // --- Medications & Logs ---
  Stream<List<Medication>> watchActiveMedications() =>
      (select(medications)..where((t) => t.isActive.equals(true))).watch();

  Future<List<Medication>> getAllMedications() => select(medications).get();

  Future<int> addMedication(MedicationsCompanion entry) =>
      into(medications).insert(entry);

  Future<void> updateMedication(int id, MedicationsCompanion entry) =>
      (update(medications)..where((t) => t.id.equals(id))).write(entry);

  Future<int> deleteMedication(int id) =>
      (delete(medications)..where((t) => t.id.equals(id))).go();

  Stream<List<MedicationLog>> watchRecentMedicationLogs({int limit = 50}) =>
      (select(medicationLogs)
            ..orderBy([(t) => OrderingTerm.desc(t.loggedAt)])
            ..limit(limit))
          .watch();

  Future<List<MedicationLog>> getLogsForMedication(int medId) =>
      (select(medicationLogs)
            ..where((t) => t.medicationId.equals(medId))
            ..orderBy([(t) => OrderingTerm.desc(t.loggedAt)]))
          .get();

  Future<int> logMedicationDose(MedicationLogsCompanion entry) =>
      into(medicationLogs).insert(entry);

  /// Records a dose and updates its medication and reward in one commit.
  Future<({Medication medication, bool refillDue})> recordMedicationDose({
    required int medicationId,
    required bool taken,
    required DateTime loggedAt,
    String? injectionSite,
  }) => transaction(() async {
    final medication = await (select(
      medications,
    )..where((t) => t.id.equals(medicationId))).getSingle();
    final nextDue = MedicationLogic.computeNextDue(
      scheduleType: medication.scheduleType,
      intervalDays: medication.intervalDays,
      reminderTime: medication.reminderTime,
      from: loggedAt,
    );
    final remaining = taken
        ? MedicationLogic.decrementRemaining(medication.remainingAmount)
        : medication.remainingAmount;
    await logMedicationDose(
      MedicationLogsCompanion.insert(
        medicationId: medicationId,
        loggedAt: loggedAt,
        status: taken ? 'taken' : 'skipped',
        injectionSite: Value(injectionSite),
      ),
    );
    final updated = medication.copyWith(
      nextDueAt: Value(nextDue),
      remainingAmount: Value(remaining),
    );
    await updateMedication(
      medicationId,
      MedicationsCompanion(
        nextDueAt: Value(nextDue),
        remainingAmount: Value(remaining),
      ),
    );
    if (taken) await awardCompanionCare();
    return (
      medication: updated,
      refillDue:
          taken &&
          MedicationLogic.shouldNotifyRefill(
            remaining,
            medication.refillThreshold,
          ),
    );
  });

  Future<Medication?> getMedication(int id) =>
      (select(medications)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<int> deleteMedicationLog(int id) =>
      (delete(medicationLogs)..where((t) => t.id.equals(id))).go();

  // --- Symptoms & Flares ---
  Stream<List<SymptomCheckIn>> watchRecentCheckIns({int limit = 30}) =>
      (select(symptomCheckIns)
            ..orderBy([(t) => OrderingTerm.desc(t.date)])
            ..limit(limit))
          .watch();

  Future<List<SymptomCheckIn>> getRecentCheckIns({int limit = 30}) =>
      (select(symptomCheckIns)
            ..orderBy([(t) => OrderingTerm.desc(t.date)])
            ..limit(limit))
          .get();

  /// Fetches all clinical collections needed for the Visit Prep PDF in parallel.
  Future<VisitPrepSnapshot> fetchVisitPrepSnapshot() async {
    final (
      profile,
      meds,
      medLogs,
      checkIns,
      flares,
      exercises,
      cogTests,
      mfis,
      moodScreeningsList,
    ) = await (
      getProfile(),
      getAllMedications(),
      (select(medicationLogs)
            ..orderBy([(t) => OrderingTerm.desc(t.loggedAt)])
            ..limit(100))
          .get(),
      getRecentCheckIns(limit: 90),
      (select(flareLogs)..orderBy([(t) => OrderingTerm.desc(t.startDate)])).get(),
      (select(exerciseLogs)
            ..orderBy([(t) => OrderingTerm.desc(t.completedAt)])
            ..limit(90))
          .get(),
      (select(cognitiveTests)
            ..orderBy([(t) => OrderingTerm.desc(t.completedAt)])
            ..limit(30))
          .get(),
      (select(mfisCheckIns)
            ..orderBy([(t) => OrderingTerm.desc(t.completedAt)])
            ..limit(30))
          .get(),
      (select(moodScreenings)
            ..orderBy([(t) => OrderingTerm.desc(t.completedAt)])
            ..limit(30))
          .get(),
    ).wait;

    return VisitPrepSnapshot(
      profile: profile,
      medications: meds,
      medLogs: medLogs,
      checkIns: checkIns,
      flares: flares,
      exerciseLogs: exercises,
      cognitiveTests: cogTests,
      mfisCheckIns: mfis,
      moodScreenings: moodScreeningsList,
    );
  }

  Future<int> addSymptomCheckIn(SymptomCheckInsCompanion entry) =>
      into(symptomCheckIns).insert(entry);

  Future<int> deleteSymptomCheckIn(int id) =>
      (delete(symptomCheckIns)..where((t) => t.id.equals(id))).go();

  Stream<List<FlareLog>> watchFlareLogs() => (select(flareLogs)
        ..orderBy([(t) => OrderingTerm.desc(t.startDate)]))
      .watch();

  Future<int> addFlareLog(FlareLogsCompanion entry) =>
      into(flareLogs).insert(entry);

  Future<void> resolveFlare(int id, DateTime endDate) =>
      (update(flareLogs)..where((t) => t.id.equals(id)))
          .write(FlareLogsCompanion(endDate: Value(endDate)));

  Future<int> deleteFlareLog(int id) =>
      (delete(flareLogs)..where((t) => t.id.equals(id))).go();

  // --- Pacing (Spoons & Hydration) ---
  Future<PacingLog> getOrCreateTodayPacing(DateTime now) =>
      transaction(() => _getOrCreateTodayPacing(now));

  Future<PacingLog> _getOrCreateTodayPacing(DateTime now) async {
    final bounds = _dayBounds(now);
    final existing = await (select(pacingLogs)
          ..where((t) =>
              t.date.isBiggerOrEqualValue(bounds.start) &
              t.date.isSmallerThanValue(bounds.end)))
        .getSingleOrNull();
    if (existing != null) return existing;
    return into(
      pacingLogs,
    ).insertReturning(PacingLogsCompanion.insert(date: bounds.start));
  }

  Stream<PacingLog?> watchTodayPacing(DateTime now) {
    final bounds = _dayBounds(now);
    return (select(pacingLogs)
          ..where((t) =>
              t.date.isBiggerOrEqualValue(bounds.start) &
              t.date.isSmallerThanValue(bounds.end)))
        .watchSingleOrNull();
  }

  Future<void> adjustTodayPacing(
    DateTime now, {
    int spoonsDelta = 0,
    int hydrationDelta = 0,
  }) => transaction(() async {
    final log = await _getOrCreateTodayPacing(now);
    final spoons = math.max(0, log.spoonsUsed + spoonsDelta);
    final hydration = hydrationDelta < 0
        ? (log.hydrationMl + hydrationDelta).clamp(0, 20000)
        : log.hydrationMl + hydrationDelta;
    await (update(pacingLogs)..where((t) => t.id.equals(log.id))).write(
      PacingLogsCompanion(
        spoonsUsed: Value(spoons),
        hydrationMl: Value(hydration),
      ),
    );
  });

  // --- Heat Settings ---
  Stream<HeatSetting> watchHeatSettings() =>
      select(heatSettings).watchSingle();

  Future<HeatSetting> getHeatSettings() =>
      select(heatSettings).getSingle();

  Future<void> updateHeatSettings(HeatSettingsCompanion entry) async {
    final existing = await getHeatSettings();
    await (update(heatSettings)..where((t) => t.id.equals(existing.id)))
        .write(entry);
  }

  // --- Vault Documents ---
  Stream<List<VaultDocument>> watchVaultDocuments() => (select(vaultDocuments)
        ..orderBy([(t) => OrderingTerm.desc(t.documentDate)]))
      .watch();

  Future<int> addVaultDocument(VaultDocumentsCompanion entry) =>
      into(vaultDocuments).insert(entry);

  Future<int> deleteVaultDocument(int id) =>
      (delete(vaultDocuments)..where((t) => t.id.equals(id))).go();

  // --- Appointments ---
  Stream<List<Appointment>> watchAppointments() => (select(appointments)
        ..orderBy([(t) => OrderingTerm.asc(t.dateTimeAt)]))
      .watch();

  Future<int> addAppointment(AppointmentsCompanion entry) =>
      into(appointments).insert(entry);

  Future<int> deleteAppointment(int id) =>
      (delete(appointments)..where((t) => t.id.equals(id))).go();

  // --- Personal Resources ---
  Stream<List<PersonalResource>> watchPersonalResources() =>
      select(personalResources).watch();

  Future<int> addPersonalResource(PersonalResourcesCompanion entry) =>
      into(personalResources).insert(entry);

  Future<int> deletePersonalResource(int id) =>
      (delete(personalResources)..where((t) => t.id.equals(id))).go();

  // --- Exercise Logs ---
  Stream<List<ExerciseLog>> watchExerciseLogs({int limit = 50}) =>
      (select(exerciseLogs)
            ..orderBy([(t) => OrderingTerm.desc(t.completedAt)])
            ..limit(limit))
          .watch();

  Future<int> addExerciseLog(ExerciseLogsCompanion entry) =>
      into(exerciseLogs).insert(entry);

  Future<int> deleteExerciseLog(int id) =>
      (delete(exerciseLogs)..where((t) => t.id.equals(id))).go();

  // --- Cognitive Tests ---
  Stream<List<CognitiveTest>> watchCognitiveTests({int limit = 30}) =>
      (select(cognitiveTests)
            ..orderBy([(t) => OrderingTerm.desc(t.completedAt)])
            ..limit(limit))
          .watch();

  Future<int> addCognitiveTest(CognitiveTestsCompanion entry) =>
      into(cognitiveTests).insert(entry);

  Future<int> deleteCognitiveTest(int id) =>
      (delete(cognitiveTests)..where((t) => t.id.equals(id))).go();

  Future<void> setCognitiveBaseline(int id, bool isBaseline) =>
      (update(cognitiveTests)..where((t) => t.id.equals(id)))
          .write(CognitiveTestsCompanion(isBaseline: Value(isBaseline)));

  // --- Companion Pet & Flare Care ---
  Stream<CompanionProfile> watchCompanionProfile() =>
      select(companionProfiles).watchSingle();

  Future<CompanionProfile> getCompanionProfile() =>
      select(companionProfiles).getSingle();

  Future<void> updateCompanionProfile(CompanionProfilesCompanion entry) async {
    final existing = await getCompanionProfile();
    await (update(companionProfiles)..where((t) => t.id.equals(existing.id)))
        .write(entry);
  }

  /// Grants XP, treats, and happiness when the user logs self-care or interacts.
  Future<void> awardCompanionCare({
    int xpDelta = 15,
    int treatsDelta = 1,
    int happinessDelta = 5,
    int calmDelta = 0,
  }) async {
    final existing = await getCompanionProfile();
    await (update(companionProfiles)..where((t) => t.id.equals(existing.id)))
        .write(
      CompanionProfilesCompanion(
        xp: Value((existing.xp + xpDelta).clamp(0, 1000000)),
        treats: Value((existing.treats + treatsDelta).clamp(0, 999)),
        happiness: Value((existing.happiness + happinessDelta).clamp(0, 100)),
        calmEnergy: Value((existing.calmEnergy + calmDelta).clamp(0, 100)),
        lastInteractedAt: Value(DateTime.now()),
      ),
    );
  }

  /// Awards petting care while capping XP earned from petting per calendar day.
  /// Happiness and comfort interactions remain unlimited. Returns the XP granted.
  Future<int> awardPettingCare({
    int xpPerPet = CompanionLogic.petXpPerAction,
    int dailyCap = CompanionLogic.dailyPetXpCap,
    int happinessDelta = 5,
    DateTime? now,
  }) async {
    final timestamp = now ?? DateTime.now();
    final existing = await getCompanionProfile();
    final grant = CompanionLogic.computePetXpGrant(
      earnedToday: existing.dailyPetXpEarned,
      lastPetXpDate: existing.lastPetXpDate,
      now: timestamp,
      xpPerPet: xpPerPet,
      dailyCap: dailyCap,
    );
    await (update(companionProfiles)..where((t) => t.id.equals(existing.id)))
        .write(
      CompanionProfilesCompanion(
        xp: Value((existing.xp + grant.grantedXp).clamp(0, 1000000)),
        happiness: Value((existing.happiness + happinessDelta).clamp(0, 100)),
        dailyPetXpEarned: Value(grant.newDailyEarned),
        lastPetXpDate: Value(grant.todayKey),
        lastInteractedAt: Value(timestamp),
      ),
    );
    return grant.grantedXp;
  }

  /// Grants Cozy Sleep rest care (+15 XP, up to 2x/day, 15m repeat/feed lock).
  Future<bool> awardCozySleep({
    DateTime? now,
    int calmDelta = 15,
  }) async {
    final timestamp = now ?? DateTime.now();
    final existing = await getCompanionProfile();
    final status = CompanionLogic.evaluateCozySleep(
      usedTodayCount: existing.dailyCozySleepCount,
      lastSleepDate: existing.lastCozySleepDate,
      lastSleepAt: existing.lastCozySleepAt,
      now: timestamp,
    );
    if (!status.canSleep) return false;

    await (update(companionProfiles)..where((t) => t.id.equals(existing.id)))
        .write(
      CompanionProfilesCompanion(
        xp: Value((existing.xp + CompanionLogic.cozySleepXp).clamp(0, 1000000)),
        calmEnergy: Value((existing.calmEnergy + calmDelta).clamp(0, 100)),
        dailyCozySleepCount: Value(status.usedToday + 1),
        lastCozySleepDate: Value(CompanionLogic.dayKey(timestamp)),
        lastCozySleepAt: Value(timestamp),
        lastInteractedAt: Value(timestamp),
      ),
    );
    return true;
  }

  /// Feeds one treat if treats > 0 and companion is not in Cozy Sleep cooldown.
  Future<bool> feedCompanionTreat({DateTime? now}) async {
    final timestamp = now ?? DateTime.now();
    final existing = await getCompanionProfile();
    final status = CompanionLogic.evaluateCozySleep(
      usedTodayCount: existing.dailyCozySleepCount,
      lastSleepDate: existing.lastCozySleepDate,
      lastSleepAt: existing.lastCozySleepAt,
      now: timestamp,
    );
    if (!status.canFeed || existing.treats <= 0) return false;

    await (update(companionProfiles)..where((t) => t.id.equals(existing.id)))
        .write(
      CompanionProfilesCompanion(
        xp: Value((existing.xp + 10).clamp(0, 1000000)),
        treats: Value((existing.treats - 1).clamp(0, 999)),
        happiness: Value((existing.happiness + 15).clamp(0, 100)),
        lastInteractedAt: Value(timestamp),
      ),
    );
    return true;
  }

  /// Completes a Companion Side Quest with daily cap (30 XP & 3 treats/day).
  Future<({int grantedXp, int grantedTreats})> completeSideQuest({
    int xpReward = CompanionLogic.sideQuestXpReward,
    int treatReward = CompanionLogic.sideQuestTreatReward,
    DateTime? now,
  }) async {
    final timestamp = now ?? DateTime.now();
    final existing = await getCompanionProfile();
    final quota = CompanionLogic.evaluateSideQuestQuota(
      xpEarnedToday: existing.dailySideQuestXpEarned,
      treatsEarnedToday: existing.dailySideQuestTreatsEarned,
      lastSideQuestDate: existing.lastSideQuestDate,
      now: timestamp,
    );
    final grantedXp = xpReward.clamp(0, quota.xpRemainingToday);
    final grantedTreats = treatReward.clamp(0, quota.treatsRemainingToday);
    if (grantedXp == 0 && grantedTreats == 0) {
      return (grantedXp: 0, grantedTreats: 0);
    }

    await (update(companionProfiles)..where((t) => t.id.equals(existing.id)))
        .write(
      CompanionProfilesCompanion(
        xp: Value((existing.xp + grantedXp).clamp(0, 1000000)),
        treats: Value((existing.treats + grantedTreats).clamp(0, 999)),
        happiness: Value((existing.happiness + 5).clamp(0, 100)),
        calmEnergy: Value((existing.calmEnergy + 10).clamp(0, 100)),
        dailySideQuestXpEarned: Value(quota.xpEarnedToday + grantedXp),
        dailySideQuestTreatsEarned:
            Value(quota.treatsEarnedToday + grantedTreats),
        lastSideQuestDate: Value(CompanionLogic.dayKey(timestamp)),
        lastInteractedAt: Value(timestamp),
      ),
    );
    return (grantedXp: grantedXp, grantedTreats: grantedTreats);
  }

  // --- Pacing Tasks (Stamina Credits Planner) ---
  Stream<List<PacingTask>> watchTodayPacingTasks(DateTime now) {
    final bounds = _dayBounds(now);
    return (select(pacingTasks)
          ..where((t) =>
              t.date.isBiggerOrEqualValue(bounds.start) &
              t.date.isSmallerThanValue(bounds.end))
          ..orderBy([
            (t) => OrderingTerm.asc(t.isCompleted),
            (t) => OrderingTerm.desc(t.id),
          ]))
        .watch();
  }

  Future<int> addPacingTask(PacingTasksCompanion entry) =>
      into(pacingTasks).insert(entry);

  Future<void> completePacingTask(
    int id, {
    required int actualSpoons,
    required bool heatWarningActive,
  }) =>
      (update(pacingTasks)..where((t) => t.id.equals(id))).write(
        PacingTasksCompanion(
          isCompleted: const Value(true),
          actualSpoons: Value(actualSpoons),
          heatWarningActive: Value(heatWarningActive),
        ),
      );

  Future<int> deletePacingTask(int id) =>
      (delete(pacingTasks)..where((t) => t.id.equals(id))).go();

  /// Defers incomplete non-Must-Do tasks for [now]'s day to tomorrow at 9:00 AM.
  Future<int> deferOptionalTasksToTomorrow(DateTime now) async {
    final bounds = _dayBounds(now);
    final tomorrow = DateTime(now.year, now.month, now.day + 1, 9);
    return (update(pacingTasks)
          ..where((t) =>
              t.date.isBiggerOrEqualValue(bounds.start) &
              t.date.isSmallerThanValue(bounds.end) &
              t.isCompleted.equals(false) &
              t.priority.isNotValue('must')))
        .write(PacingTasksCompanion(date: Value(tomorrow)));
  }

  // --- MFIS-5 Fatigue Check-Ins ---
  Stream<List<MfisCheckIn>> watchMfisCheckIns({int limit = 30}) =>
      (select(mfisCheckIns)
            ..orderBy([(t) => OrderingTerm.desc(t.completedAt)])
            ..limit(limit))
          .watch();

  Future<int> addMfisCheckIn(MfisCheckInsCompanion entry) =>
      into(mfisCheckIns).insert(entry);

  Future<int> deleteMfisCheckIn(int id) =>
      (delete(mfisCheckIns)..where((t) => t.id.equals(id))).go();

  // --- Daily Treat Missions ---
  Future<void> ensureTodayMissions({DateTime? now}) async {
    final day = now ?? DateTime.now();
    final key = CompanionLogic.dayKey(day);
    await transaction(() async {
      final existing = await (select(dailyMissions)
            ..where((t) => t.dateKey.equals(key)))
          .get();
      if (existing.length >= DailyMissionsLogic.dailyMissionCount) return;

      final existingSlots = existing.map((e) => e.slotIndex).toSet();
      final existingIds = existing.map((e) => e.missionId).toSet();
      final candidates = DailyMissionsLogic.pickDailyMissions(
        date: day,
        count: DailyMissionsLogic.dailyMissionCount + existingIds.length,
      ).where((m) => !existingIds.contains(m.id)).toList();

      var candidateIdx = 0;
      for (var slot = 0; slot < DailyMissionsLogic.dailyMissionCount; slot++) {
        if (existingSlots.contains(slot)) continue;
        final chosen = candidateIdx < candidates.length
            ? candidates[candidateIdx++]
            : DailyMissionsLogic.pickReplacementMission(
                excludedIds: existingIds,
              );
        existingIds.add(chosen.id);
        await into(dailyMissions).insert(
          DailyMissionsCompanion.insert(
            dateKey: key,
            slotIndex: slot,
            missionId: chosen.id,
          ),
        );
      }
    });
  }

  Stream<List<DailyMission>> watchTodayMissions(DateTime now) {
    final key = CompanionLogic.dayKey(now);
    return (select(dailyMissions)
          ..where((t) => t.dateKey.equals(key))
          ..orderBy([(t) => OrderingTerm.asc(t.slotIndex)]))
        .watch();
  }

  /// Marks [id] completed and grants treats, XP, happiness, and calm energy.
  /// Returns the completed mission template, or null if already done / missing.
  Future<DailyMissionTemplate?> completeDailyMission(int id, {DateTime? now}) =>
      transaction(() async {
        final row = await (select(
          dailyMissions,
        )..where((t) => t.id.equals(id))).getSingleOrNull();
        if (row == null || row.isCompleted) return null;

        final updated =
            await (update(dailyMissions)
                  ..where((t) => t.id.equals(id) & t.isCompleted.equals(false)))
                .write(
                  DailyMissionsCompanion(
                    isCompleted: const Value(true),
                    completedAt: Value(now ?? DateTime.now()),
                  ),
                );
        if (updated == 0) return null;

        final template = DailyMissionsLogic.resolveMission(
          missionId: row.missionId,
          customTitle: row.customTitle,
          customBenefit: row.customBenefit,
        );
        await awardCompanionCare(
          xpDelta: template.xpReward,
          treatsDelta: template.treatReward,
          happinessDelta: 8,
          calmDelta: 5,
        );
        return template;
      });

  /// Swaps an incomplete mission slot if the user has weekly rerolls remaining.
  Future<bool> rerollDailyMission(
    int id, {
    DateTime? now,
    math.Random? rng,
  }) async {
    final timestamp = now ?? DateTime.now();
    final row = await (select(dailyMissions)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (row == null || row.isCompleted) return false;

    final pet = await getCompanionProfile();
    final reroll = DailyMissionsLogic.consumeWeeklyReroll(
      usedThisWeek: pet.weeklyMissionRerollsUsed,
      lastRerollWeek: pet.lastMissionRerollWeek,
      now: timestamp,
    );
    if (!reroll.allowed) return false;

    final sameDayRows = await (select(dailyMissions)
          ..where((t) => t.dateKey.equals(row.dateKey)))
        .get();
    final excludedIds = sameDayRows.map((m) => m.missionId).toSet();
    final replacement = DailyMissionsLogic.pickReplacementMission(
      excludedIds: excludedIds,
      rng: rng,
    );

    await transaction(() async {
      await (update(dailyMissions)..where((t) => t.id.equals(id))).write(
        DailyMissionsCompanion(
          missionId: Value(replacement.id),
          customTitle: const Value(null),
          customBenefit: const Value(null),
        ),
      );
      await (update(companionProfiles)..where((t) => t.id.equals(pet.id)))
          .write(
        CompanionProfilesCompanion(
          weeklyMissionRerollsUsed: Value(reroll.newUsed),
          lastMissionRerollWeek: Value(reroll.currentWeekKey),
        ),
      );
    });
    return true;
  }

  // --- Morning Check-Ins (CSD-M / SQS + Energy/Readiness + To-Do -> Mission Sync) ---
  Stream<MorningCheckIn?> watchTodayMorningCheckIn(DateTime now) {
    final key = CompanionLogic.dayKey(now);
    return (select(morningCheckIns)..where((t) => t.dateKey.equals(key)))
        .watchSingleOrNull();
  }

  Stream<List<MorningCheckIn>> watchRecentMorningCheckIns({int limit = 14}) =>
      (select(morningCheckIns)
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)])
            ..limit(limit))
          .watch();

  Future<int> deleteMorningCheckIn(int id) =>
      (delete(morningCheckIns)..where((t) => t.id.equals(id))).go();

  /// Saves (or updates) today's Morning Check-In and optionally weaves any
  /// prioritized to-do items & gentle energy adaptation into Pacing & Daily Missions.
  /// Returns true if this was the first check-in logged today (awarding +15 XP & +1 treat).
  Future<bool> saveMorningCheckIn({
    required DateTime now,
    required int bedtimeMinutes,
    required int wakeTimeMinutes,
    required int sleepOnsetMinutes,
    required int awakeningsCount,
    required int wasoMinutes,
    required int sleepQuality,
    required int refreshedScore,
    required int energyLevel,
    required int readinessLevel,
    required List<String> disruptors,
    required List<String> todos,
    List<({String title, String priority})>? prioritizedTodos,
    bool syncTodosToMissions = true,
    bool syncTodosToPacing = true,
  }) async {
    final key = CompanionLogic.dayKey(now);
    final rawItems = prioritizedTodos ??
        todos.map((t) => (title: t, priority: TaskPriority.must.id)).toList();
    final cleanItems = rawItems
        .map((e) => (
              title: e.title.trim(),
              priority: TaskPriority.fromId(e.priority).id,
            ))
        .where((e) => e.title.isNotEmpty)
        .take(3)
        .toList();
    cleanItems.sort(
      (a, b) => TaskPriority.fromId(a.priority)
          .sortOrder
          .compareTo(TaskPriority.fromId(b.priority).sortOrder),
    );
    final encodedTodos = jsonEncode(
      cleanItems
          .map((e) => {'title': e.title, 'priority': e.priority})
          .toList(),
    );

    final existing = await (select(morningCheckIns)
          ..where((t) => t.dateKey.equals(key)))
        .getSingleOrNull();

    final isFirstToday = existing == null;
    if (existing == null) {
      await into(morningCheckIns).insert(
        MorningCheckInsCompanion.insert(
          dateKey: key,
          createdAt: now,
          bedtimeMinutes: bedtimeMinutes,
          wakeTimeMinutes: wakeTimeMinutes,
          sleepOnsetMinutes: Value(sleepOnsetMinutes),
          awakeningsCount: Value(awakeningsCount),
          wasoMinutes: Value(wasoMinutes),
          sleepQuality: sleepQuality,
          refreshedScore: refreshedScore,
          energyLevel: energyLevel,
          readinessLevel: readinessLevel,
          disruptorsJson: Value(jsonEncode(disruptors)),
          todosJson: Value(encodedTodos),
        ),
      );
      await awardCompanionCare(
        xpDelta: 15,
        treatsDelta: 1,
        happinessDelta: 5,
      );
    } else {
      await (update(morningCheckIns)..where((t) => t.id.equals(existing.id)))
          .write(
        MorningCheckInsCompanion(
          bedtimeMinutes: Value(bedtimeMinutes),
          wakeTimeMinutes: Value(wakeTimeMinutes),
          sleepOnsetMinutes: Value(sleepOnsetMinutes),
          awakeningsCount: Value(awakeningsCount),
          wasoMinutes: Value(wasoMinutes),
          sleepQuality: Value(sleepQuality),
          refreshedScore: Value(refreshedScore),
          energyLevel: Value(energyLevel),
          readinessLevel: Value(readinessLevel),
          disruptorsJson: Value(jsonEncode(disruptors)),
          todosJson: Value(encodedTodos),
        ),
      );
    }

    if (syncTodosToPacing && cleanItems.isNotEmpty) {
      final bounds = _dayBounds(now);
      final existingTasks = await (select(pacingTasks)
            ..where((t) =>
                t.date.isBiggerOrEqualValue(bounds.start) &
                t.date.isSmallerThanValue(bounds.end)))
          .get();
      final existingTitles =
          existingTasks.map((t) => t.title.trim().toLowerCase()).toSet();
      for (final item in cleanItems) {
        if (existingTitles.contains(item.title.toLowerCase())) continue;
        existingTitles.add(item.title.toLowerCase());
        await addPacingTask(
          PacingTasksCompanion.insert(
            date: now,
            title: item.title,
            priority: Value(item.priority),
            loadType: const Value('both'),
            estimatedSpoons: const Value(1),
          ),
        );
      }
    }

    await applyMorningCheckInToMissions(
      now: now,
      sleepQuality: sleepQuality,
      energyLevel: energyLevel,
      readinessLevel: readinessLevel,
      todos: syncTodosToMissions
          ? cleanItems.map((e) => e.title).toList()
          : const [],
    );

    return isFirstToday;
  }

  /// Updates incomplete today mission slots with user to-dos and/or gentle
  /// energy-matched missions without touching already completed missions.
  Future<void> applyMorningCheckInToMissions({
    required DateTime now,
    required int sleepQuality,
    required int energyLevel,
    required int readinessLevel,
    required List<String> todos,
  }) async {
    await ensureTodayMissions(now: now);
    final key = CompanionLogic.dayKey(now);
    final rows = await (select(dailyMissions)
          ..where((t) => t.dateKey.equals(key))
          ..orderBy([(t) => OrderingTerm.asc(t.slotIndex)]))
        .get();

    final openSlots = rows.where((r) => !r.isCompleted).toList();
    if (openSlots.isEmpty) return;

    final cleanTodos =
        todos.map((t) => t.trim()).where((t) => t.isNotEmpty).toList();
    final preferGentle = MorningCheckInLogic.prefersGentleMissions(
      sleepQuality: sleepQuality,
      energyLevel: energyLevel,
      readinessLevel: readinessLevel,
    );

    final assignedCount = math.min(cleanTodos.length, openSlots.length);
    for (var i = 0; i < assignedCount; i++) {
      final slot = openSlots[i];
      await (update(dailyMissions)..where((t) => t.id.equals(slot.id))).write(
        DailyMissionsCompanion(
          missionId: const Value(DailyMissionsLogic.customTodoMissionId),
          customTitle: Value(cleanTodos[i]),
          customBenefit: const Value('Added from your Morning Check-In to-do list.'),
        ),
      );
    }

    final remainingSlots = openSlots.skip(assignedCount).toList();
    if (preferGentle && remainingSlots.isNotEmpty) {
      final excluded = rows
          .where((r) => !remainingSlots.any((rem) => rem.id == r.id))
          .map((r) => r.missionId)
          .toSet();
      final gentlePicks = DailyMissionsLogic.pickGentleMissions(
        excludedIds: excluded,
        count: remainingSlots.length,
      );
      for (var i = 0; i < remainingSlots.length && i < gentlePicks.length; i++) {
        await (update(dailyMissions)
              ..where((t) => t.id.equals(remainingSlots[i].id)))
            .write(
          DailyMissionsCompanion(
            missionId: Value(gentlePicks[i].id),
            customTitle: const Value(null),
            customBenefit: const Value(null),
          ),
        );
      }
    }
  }

  // --- Mood & Anxiety Screenings (PHQ-2 / GAD-2 / PHQ-4) ---
  Stream<List<MoodScreening>> watchMoodScreenings({int limit = 30}) =>
      (select(moodScreenings)
            ..orderBy([(t) => OrderingTerm.desc(t.completedAt)])
            ..limit(limit))
          .watch();

  Future<int> addMoodScreening(MoodScreeningsCompanion entry) =>
      into(moodScreenings).insert(entry);

  Future<int> deleteMoodScreening(int id) =>
      (delete(moodScreenings)..where((t) => t.id.equals(id))).go();
}
