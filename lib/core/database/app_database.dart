import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqlcipher_flutter_libs/sqlcipher_flutter_libs.dart';
import 'package:sqlite3/open.dart';

import 'tables.dart';

part 'app_database.g.dart';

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
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  /// Opens the encrypted SQLCipher database on device.
  static Future<AppDatabase> openEncrypted(String encryptionKey) async {
    if (Platform.isAndroid) {
      open.overrideFor(OperatingSystem.android, openCipherOnAndroid);
    }
    final dir = await getApplicationDocumentsDirectory();
    final dbFile = File(p.join(dir.path, 'ms_companion_encrypted.sqlite'));

    final executor = NativeDatabase.createInBackground(
      dbFile,
      setup: (rawDb) {
        final escaped = encryptionKey.replaceAll("'", "''");
        rawDb.execute("PRAGMA key = '$escaped';");
        rawDb.execute('PRAGMA cipher_compatibility = 4;');
      },
    );
    final db = AppDatabase(executor);
    await db.ensureDefaults();
    return db;
  }

  /// In-memory database for unit tests.
  factory AppDatabase.inMemory() {
    return AppDatabase(NativeDatabase.memory());
  }

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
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
        },
      );

  /// Ensures singleton rows exist for HealthProfile and HeatSettings.
  Future<void> ensureDefaults() async {
    final profiles = await select(healthProfiles).get();
    if (profiles.isEmpty) {
      await into(healthProfiles).insert(const HealthProfilesCompanion());
    }
    final heat = await select(heatSettings).get();
    if (heat.isEmpty) {
      await into(heatSettings).insert(const HeatSettingsCompanion());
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

  Future<int> deleteMedicationLog(int id) =>
      (delete(medicationLogs)..where((t) => t.id.equals(id))).go();

  // --- Symptoms & Flares ---
  Stream<List<SymptomCheckIn>> watchRecentCheckIns({int limit = 30}) =>
      (select(symptomCheckIns)
            ..orderBy([(t) => OrderingTerm.desc(t.date)])
            ..limit(limit))
          .watch();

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
  Future<PacingLog> getOrCreateTodayPacing(DateTime now) async {
    final startOfDay = DateTime(now.year, now.month, now.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));
    final existing = await (select(pacingLogs)
          ..where((t) =>
              t.date.isBiggerOrEqualValue(startOfDay) &
              t.date.isSmallerThanValue(endOfDay)))
        .getSingleOrNull();
    if (existing != null) return existing;
    final id = await into(pacingLogs).insert(
      PacingLogsCompanion.insert(date: startOfDay),
    );
    return (select(pacingLogs)..where((t) => t.id.equals(id))).getSingle();
  }

  Stream<PacingLog?> watchTodayPacing(DateTime now) {
    final startOfDay = DateTime(now.year, now.month, now.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));
    return (select(pacingLogs)
          ..where((t) =>
              t.date.isBiggerOrEqualValue(startOfDay) &
              t.date.isSmallerThanValue(endOfDay)))
        .watchSingleOrNull();
  }

  Future<void> updatePacing(int id, {int? spoonsUsed, int? hydrationMl}) =>
      (update(pacingLogs)..where((t) => t.id.equals(id))).write(
        PacingLogsCompanion(
          spoonsUsed:
              spoonsUsed != null ? Value(spoonsUsed) : const Value.absent(),
          hydrationMl:
              hydrationMl != null ? Value(hydrationMl) : const Value.absent(),
        ),
      );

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
}
