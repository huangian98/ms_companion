import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:ms_companion/core/database/app_database.dart';
import 'package:ms_companion/core/security/security_service.dart';
import 'package:ms_companion/features/reports/report_service.dart';

void main() {
  late AppDatabase db;

  setUp(() async {
    db = AppDatabase.inMemory();
    await db.ensureDefaults();
  });

  tearDown(() async {
    await db.close();
  });

  test('stores profile, meds, check-ins and builds valid PDF & CSV', () async {
    await db.updateProfile(
      const HealthProfilesCompanion(
        fullName: Value('Alex'),
        msType: Value('RRMS'),
      ),
    );
    await db.addMedication(
      MedicationsCompanion.insert(
        name: 'Kesimpta',
        category: 'injection',
        dosage: '20mg',
        scheduleType: 'monthly',
      ),
    );
    await db.addSymptomCheckIn(
      SymptomCheckInsCompanion.insert(
        date: DateTime(2026, 12, 1),
        fatigue: const Value(3),
        brainFog: const Value(2),
        helpersJson: const Value('["Prioritizing tasks"]'),
        barriersJson: const Value('["Heat / temperature"]'),
      ),
    );
    await db.addFlareLog(
      FlareLogsCompanion.insert(
        startDate: DateTime(2026, 11, 20),
        symptoms: 'Right hand tingling',
      ),
    );

    final profile = await db.getProfile();
    final meds = await db.getAllMedications();
    final checkIns = await db.watchRecentCheckIns().first;
    final flares = await db.watchFlareLogs().first;

    final exId = await db.addExerciseLog(
      ExerciseLogsCompanion.insert(
        completedAt: DateTime(2026, 12, 1),
        title: 'Seated Stretch',
        durationMinutes: 10,
      ),
    );
    final exercises = await db.watchExerciseLogs().first;
    expect(exercises, hasLength(1));

    final cogId = await db.addCognitiveTest(
      CognitiveTestsCompanion.insert(
        completedAt: DateTime(2026, 12, 1),
        score: 18,
        totalAttempts: 20,
        durationSeconds: 30,
        avgReactionMs: const Value(1100),
        pdqScore: const Value(4),
        isBaseline: const Value(true),
      ),
    );
    final cogTests = await db.watchCognitiveTests().first;
    expect(cogTests, hasLength(1));
    expect(cogTests.first.isBaseline, isTrue);

    final taskId = await db.addPacingTask(
      PacingTasksCompanion.insert(
        date: DateTime(2026, 12, 1),
        title: 'Physio',
        loadType: const Value('physical'),
        estimatedSpoons: const Value(3),
      ),
    );
    await db.completePacingTask(taskId, actualSpoons: 4, heatWarningActive: true);
    final tasks = await db.watchTodayPacingTasks(DateTime(2026, 12, 1)).first;
    expect(tasks, hasLength(1));
    expect(tasks.first.isCompleted, isTrue);
    expect(tasks.first.actualSpoons, 4);
    await db.deletePacingTask(taskId);

    final mfisId = await db.addMfisCheckIn(
      MfisCheckInsCompanion.insert(
        completedAt: DateTime(2026, 12, 1),
        totalScore: 9,
        physicalScore: 4,
        cognitiveScore: 3,
        psychosocialScore: 2,
      ),
    );
    final mfisList = await db.watchMfisCheckIns().first;
    expect(mfisList, hasLength(1));

    final pdfBytes = await ReportService.buildNeurologistVisitPdf(
      profile: profile,
      medications: meds,
      medLogs: [],
      checkIns: checkIns,
      flares: flares,
      exerciseLogs: exercises,
      cognitiveTests: cogTests,
      mfisCheckIns: mfisList,
    );
    expect(utf8.decode(pdfBytes.take(4).toList()), '%PDF');

    await db.deleteMfisCheckIn(mfisId);
    expect(await db.watchMfisCheckIns().first, isEmpty);

    await db.deleteExerciseLog(exId);
    await db.deleteCognitiveTest(cogId);
    expect(await db.watchExerciseLogs().first, isEmpty);
    expect(await db.watchCognitiveTests().first, isEmpty);

    final csv = ReportService.buildCheckInsCsv(checkIns);
    expect(csv, contains('Fatigue'));
    expect(csv, contains('Helpers'));
    expect(csv, contains('Barriers'));
    expect(csv, contains('Prioritizing tasks'));
    expect(csv, contains('Heat / temperature'));
    expect(csv, contains('3'));

    await db.deleteSymptomCheckIn(checkIns.first.id);
    await db.deleteFlareLog(flares.first.id);
    expect(await db.watchRecentCheckIns().first, isEmpty);
    expect(await db.watchFlareLogs().first, isEmpty);

    await db.updateMedication(
      meds.first.id,
      const MedicationsCompanion(dosage: Value('40mg')),
    );
    final updatedMeds = await db.getAllMedications();
    expect(updatedMeds.first.dosage, '40mg');

    final logId = await db.logMedicationDose(
      MedicationLogsCompanion.insert(
        medicationId: meds.first.id,
        loggedAt: DateTime(2026, 12, 1),
        status: 'taken',
      ),
    );
    await db.deleteMedicationLog(logId);
    expect(await db.getLogsForMedication(meds.first.id), isEmpty);

    final initialPet = await db.getCompanionProfile();
    expect(initialPet.petName, 'Mochi');
    expect(initialPet.petColor, 'classic');
    expect(initialPet.petHat, 'none');
    expect(initialPet.petGlasses, 'none');
    expect(initialPet.petAccessory, 'none');
    expect(initialPet.petBackdrop, 'meadow');

    await db.updateCompanionProfile(
      const CompanionProfilesCompanion(
        petSpecies: Value('bunny'),
        petColor: Value('lavender'),
        petHat: Value('beret'),
        petGlasses: Value('round'),
        petAccessory: Value('scarf'),
        petBackdrop: Value('starry'),
      ),
    );
    final customPet = await db.getCompanionProfile();
    expect(customPet.petSpecies, 'bunny');
    expect(customPet.petColor, 'lavender');
    expect(customPet.petHat, 'beret');
    expect(customPet.petGlasses, 'round');
    expect(customPet.petAccessory, 'scarf');
    expect(customPet.petBackdrop, 'starry');

    await db.awardCompanionCare(xpDelta: 120, treatsDelta: 2, happinessDelta: 10);
    final updatedPet = await db.getCompanionProfile();
    expect(updatedPet.xp, 120);
    expect(updatedPet.treats, 5);
    expect(updatedPet.happiness, 85);

    // Daily petting XP cap: 5 rewarded pets x 5 XP = 25 XP max per calendar day.
    final day1 = DateTime(2026, 12, 4, 10, 0);
    var xpBefore = updatedPet.xp;
    for (var i = 0; i < 5; i++) {
      final granted = await db.awardPettingCare(now: day1);
      expect(granted, 5);
    }
    final grantedAfterCap = await db.awardPettingCare(now: day1);
    expect(grantedAfterCap, 0);
    final cappedPet = await db.getCompanionProfile();
    expect(cappedPet.xp, xpBefore + 25);
    expect(cappedPet.dailyPetXpEarned, 25);
    expect(cappedPet.lastPetXpDate, '2026-12-04');
    // Comfort happiness still reaches 100 even after daily petting XP cap is hit.
    expect(cappedPet.happiness, 100);

    // Next calendar day resets the daily petting XP cap.
    final day2 = DateTime(2026, 12, 5, 8, 30);
    final grantedDay2 = await db.awardPettingCare(now: day2);
    expect(grantedDay2, 5);
    final day2Pet = await db.getCompanionProfile();
    expect(day2Pet.xp, xpBefore + 30);
    expect(day2Pet.dailyPetXpEarned, 5);
    expect(day2Pet.lastPetXpDate, '2026-12-05');
  });

  test('neutralizes CSV formula prefixes and verifies PBKDF2 PIN hashing', () {
    expect(ReportService.sanitizeCsvCell('=SUM(A1)'), "'=SUM(A1)");
    expect(ReportService.sanitizeCsvCell('+cmd'), "'+cmd");
    expect(ReportService.sanitizeCsvCell('Normal note'), 'Normal note');

    final hashed = SecurityService.hashPinWithPbkdf2(
      '1234',
      saltBytes: List<int>.filled(16, 7),
    );
    expect(hashed, startsWith('pbkdf2_v2:'));
    expect(SecurityService.verifyPinHash('1234', hashed), isTrue);
    expect(SecurityService.verifyPinHash('9999', hashed), isFalse);
  });

  test('fetchVisitPrepSnapshot aggregates tables and SQLite indexes exist',
      () async {
    await db.updateProfile(
      const HealthProfilesCompanion(fullName: Value('Sam')),
    );
    await db.addMedication(
      MedicationsCompanion.insert(
        name: 'Kesimpta',
        category: 'injection',
        dosage: '20 mg',
        scheduleType: 'monthly',
      ),
    );
    await db.addSymptomCheckIn(
      SymptomCheckInsCompanion.insert(date: DateTime(2026, 12, 5, 9, 0)),
    );
    await db.addMoodScreening(
      MoodScreeningsCompanion.insert(
        completedAt: DateTime(2026, 12, 5, 10, 0),
        phq2Score: 1,
        gad2Score: 1,
        totalScore: 2,
      ),
    );

    final snap = await db.fetchVisitPrepSnapshot();
    expect(snap.profile.fullName, 'Sam');
    expect(snap.medications.length, 1);
    expect(snap.checkIns.length, 1);
    expect(snap.moodScreenings.length, 1);

    final indexRows = await db
        .customSelect(
          "SELECT name FROM sqlite_master WHERE type = 'index' AND name LIKE 'idx_%'",
        )
        .get();
    final indexNames = indexRows.map((r) => r.read<String>('name')).toSet();
    expect(
      indexNames,
      containsAll([
        'idx_symptom_check_ins_date',
        'idx_medication_logs_med_logged',
        'idx_pacing_logs_date',
        'idx_daily_missions_date_slot',
        'idx_mood_screenings_completed',
      ]),
    );
  });
  test('concurrent pacing calls share a row and apply every delta', () async {
    final day = DateTime(2026, 12, 6);
    final rows = await Future.wait([
      db.getOrCreateTodayPacing(day),
      db.getOrCreateTodayPacing(day),
    ]);
    expect(rows[0].id, rows[1].id);
    await Future.wait([
      db.adjustTodayPacing(day, hydrationDelta: 250),
      db.adjustTodayPacing(day, hydrationDelta: 250, spoonsDelta: 1),
    ]);
    final result = await db.watchTodayPacing(day).first;
    expect(result?.hydrationMl, 500);
    expect(result?.spoonsUsed, 1);
  });

  test('pacing queries and deferrals follow local calendar days', () async {
    for (final day in [DateTime(2026, 4, 5), DateTime(2026, 10, 4)]) {
      final next = DateTime(day.year, day.month, day.day + 1);
      await db.addPacingTask(
        PacingTasksCompanion.insert(
          date: DateTime(day.year, day.month, day.day, 23, 30),
          title: 'Today',
          priority: const Value('optional'),
        ),
      );
      await db.addPacingTask(
        PacingTasksCompanion.insert(
          date: DateTime(next.year, next.month, next.day, 0, 30),
          title: 'Tomorrow',
        ),
      );
      expect((await db.watchTodayPacingTasks(day).first).map((t) => t.title), [
        'Today',
      ]);
      expect(await db.deferOptionalTasksToTomorrow(day), 1);
      final tasks = await db.watchTodayPacingTasks(next).first;
      expect(tasks.singleWhere((t) => t.title == 'Today').date.hour, 9);
    }
  });

  test(
    'overlapping dose logs decrement fresh supply and grant both rewards',
    () async {
      final id = await db.addMedication(
        MedicationsCompanion.insert(
          name: 'Test medication',
          category: 'oral',
          dosage: '1',
          scheduleType: 'daily',
          remainingAmount: const Value(3),
        ),
      );
      final time = DateTime(2026, 12, 6, 12);
      final before = await db.getCompanionProfile();
      await Future.wait([
        db.recordMedicationDose(medicationId: id, taken: true, loggedAt: time),
        db.recordMedicationDose(medicationId: id, taken: true, loggedAt: time),
      ]);
      expect((await db.getMedication(id))?.remainingAmount, 1);
      expect(await db.getLogsForMedication(id), hasLength(2));
      expect((await db.getCompanionProfile()).xp, before.xp + 30);
    },
  );

  test('mission completion grants its reward once under concurrency', () async {
    final day = DateTime(2026, 12, 6);
    await db.ensureTodayMissions(now: day);
    final mission = (await db.watchTodayMissions(day).first).first;
    final before = await db.getCompanionProfile();
    final results = await Future.wait([
      db.completeDailyMission(mission.id, now: day),
      db.completeDailyMission(mission.id, now: day),
    ]);
    final reward = results.nonNulls.single;
    expect((await db.getCompanionProfile()).xp, before.xp + reward.xpReward);
  });
}
