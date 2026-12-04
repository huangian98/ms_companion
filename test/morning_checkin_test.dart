import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms_companion/core/database/app_database.dart';
import 'package:ms_companion/core/providers.dart';
import 'package:ms_companion/features/companion/daily_missions_logic.dart';
import 'package:ms_companion/features/symptoms/morning_checkin_logic.dart';
import 'package:ms_companion/features/symptoms/morning_checkin_screen.dart';

void main() {
  group('MorningCheckInLogic', () {
    test('calculates overnight sleep duration and efficiency cleanly', () {
      // 11:00 PM (1380) to 7:00 AM (420) = 8h (480m) in bed.
      // 20m onset + 20m awake = 440m (7h 20m) sleep, 92% efficiency.
      final metrics = MorningCheckInLogic.calculateSleepMetrics(
        bedtimeMinutes: 23 * 60,
        wakeTimeMinutes: 7 * 60,
        sleepOnsetMinutes: 20,
        wasoMinutes: 20,
      );
      expect(metrics.timeInBedMinutes, 480);
      expect(metrics.totalSleepMinutes, 440);
      expect(metrics.sleepEfficiencyPercent, 92);
      expect(MorningCheckInLogic.formatDuration(440), '7h 20m');
      expect(MorningCheckInLogic.formatClockMinutes(23 * 60), '11:00 PM');
      expect(MorningCheckInLogic.formatClockMinutes(6 * 60 + 5), '6:05 AM');
    });

    test('detects gentle mission preference & builds tailored summary', () {
      const sleep = SleepMetrics(
        timeInBedMinutes: 420,
        totalSleepMinutes: 360,
        sleepEfficiencyPercent: 86,
      );
      expect(
        MorningCheckInLogic.prefersGentleMissions(
          sleepQuality: 4,
          energyLevel: 2,
          readinessLevel: 3,
        ),
        isTrue,
      );
      expect(
        MorningCheckInLogic.prefersGentleMissions(
          sleepQuality: 4,
          energyLevel: 4,
          readinessLevel: 4,
        ),
        isFalse,
      );

      final gentleSummary = MorningCheckInLogic.buildReadinessSummary(
        sleep: sleep,
        sleepQuality: 2,
        energyLevel: 2,
        readinessLevel: 2,
      );
      expect(gentleSummary.toLowerCase(), contains('gentle pacing'));
    });
  });

  group('MorningCheckIn DB & Daily Missions Sync', () {
    test('upserts check-in, syncs todos without overwriting completed slots, and rerolls cleanly',
        () async {
      final db = AppDatabase.inMemory();
      await db.ensureDefaults();

      final morning = DateTime(2026, 12, 4, 8, 15);
      await db.ensureTodayMissions(now: morning);
      final initialMissions = await db.watchTodayMissions(morning).first;
      expect(initialMissions, hasLength(3));

      // Complete slot 0 BEFORE doing morning check-in.
      await db.completeDailyMission(initialMissions[0].id, now: morning);
      final petAfterSlot0 = await db.getCompanionProfile();
      final treatsAfterSlot0 = petAfterSlot0.treats;

      // Save morning check-in with 2 to-dos + low energy (energyLevel: 2).
      final firstSave = await db.saveMorningCheckIn(
        now: morning,
        bedtimeMinutes: 22 * 60 + 30,
        wakeTimeMinutes: 6 * 60 + 30,
        sleepOnsetMinutes: 15,
        awakeningsCount: 1,
        wasoMinutes: 15,
        sleepQuality: 3,
        refreshedScore: 3,
        energyLevel: 2,
        readinessLevel: 2,
        disruptors: const ['Spasticity'],
        todos: const ['Call neurologist office', 'Reply to Maya'],
      );
      expect(firstSave, isTrue);

      // Re-saving same day updates entry without granting duplicate check-in reward.
      final secondSave = await db.saveMorningCheckIn(
        now: morning,
        bedtimeMinutes: 22 * 60 + 30,
        wakeTimeMinutes: 6 * 60 + 30,
        sleepOnsetMinutes: 15,
        awakeningsCount: 1,
        wasoMinutes: 15,
        sleepQuality: 3,
        refreshedScore: 3,
        energyLevel: 2,
        readinessLevel: 2,
        disruptors: const ['Spasticity'],
        todos: const ['Call neurologist office', 'Reply to Maya'],
      );
      expect(secondSave, isFalse);

      final savedCheckIn = await db.watchTodayMorningCheckIn(morning).first;
      expect(savedCheckIn, isNotNull);
      expect(savedCheckIn!.energyLevel, 2);

      // Completed slot 0 stayed intact; open slots 1 & 2 received user to-dos.
      final syncedMissions = await db.watchTodayMissions(morning).first;
      expect(syncedMissions[0].isCompleted, isTrue);
      expect(syncedMissions[0].missionId, initialMissions[0].missionId);
      expect(syncedMissions[1].missionId, DailyMissionsLogic.customTodoMissionId);
      expect(syncedMissions[1].customTitle, 'Call neurologist office');
      expect(syncedMissions[2].missionId, DailyMissionsLogic.customTodoMissionId);
      expect(syncedMissions[2].customTitle, 'Reply to Maya');

      // Completing a custom to-do mission awards +2 treats & +15 XP.
      final grantedCustom =
          await db.completeDailyMission(syncedMissions[1].id, now: morning);
      expect(grantedCustom?.treatReward, 2);
      expect(grantedCustom?.xpReward, 15);
      final petAfterCustom = await db.getCompanionProfile();
      // +1 from morning check-in + 2 from custom todo mission = +3
      expect(petAfterCustom.treats, treatsAfterSlot0 + 3);

      // Rerolling custom slot 2 restores a catalog mission and clears customTitle.
      final rerolled =
          await db.rerollDailyMission(syncedMissions[2].id, now: morning);
      expect(rerolled, isTrue);
      final afterReroll = await db.watchTodayMissions(morning).first;
      expect(afterReroll[2].missionId,
          isNot(DailyMissionsLogic.customTodoMissionId));
      expect(afterReroll[2].customTitle, isNull);

      // Prioritized Morning Check-In to-dos sync into PacingTasks sorted by
      // priority and deferOptionalTasksToTomorrow only defers non-Must-Do items.
      final day2 = DateTime(2026, 12, 5, 8, 30);
      await db.saveMorningCheckIn(
        now: day2,
        bedtimeMinutes: 23 * 60,
        wakeTimeMinutes: 7 * 60,
        sleepOnsetMinutes: 15,
        awakeningsCount: 0,
        wasoMinutes: 0,
        sleepQuality: 4,
        refreshedScore: 4,
        energyLevel: 3,
        readinessLevel: 3,
        disruptors: const [],
        todos: const ['Wash car', 'Take DMT pill'],
        prioritizedTodos: const [
          (title: 'Wash car', priority: 'nice'),
          (title: 'Take DMT pill', priority: 'must'),
        ],
      );
      final day2Missions = await db.watchTodayMissions(day2).first;
      expect(day2Missions[0].customTitle, 'Take DMT pill');
      expect(day2Missions[1].customTitle, 'Wash car');

      final day2Tasks = await db.watchTodayPacingTasks(day2).first;
      expect(day2Tasks, hasLength(2));
      final deferredCount = await db.deferOptionalTasksToTomorrow(day2);
      expect(deferredCount, 1);

      final remainingDay2Tasks = await db.watchTodayPacingTasks(day2).first;
      expect(remainingDay2Tasks, hasLength(1));
      expect(remainingDay2Tasks.single.title, 'Take DMT pill');

      final tomorrowTasks = await db
          .watchTodayPacingTasks(day2.add(const Duration(days: 1)))
          .first;
      expect(tomorrowTasks, hasLength(1));
      expect(tomorrowTasks.single.title, 'Wash car');

      await db.close();
    });
  });

  testWidgets('MorningCheckInScreen renders cleanly on 390x844 and saves',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final db = AppDatabase.inMemory();
    await db.ensureDefaults();

    try {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [databaseProvider.overrideWithValue(db)],
          child: const MaterialApp(home: MorningCheckInScreen()),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Morning Check-In'), findsOneWidget);
      expect(find.text('1. Sleep Time & Continuity'), findsOneWidget);
      expect(tester.takeException(), isNull);

      final listScrollable = find.byType(Scrollable).first;
      await tester.scrollUntilVisible(
        find.text('4. Optional To-Do List (Up to 3)'),
        200,
        scrollable: listScrollable,
      );
      await tester.enterText(
        find.byType(TextField),
        'Drink herbal tea by the window',
      );
      await tester.tap(find.text('Add'));
      await tester.pump();
      expect(
        find.text('Drink herbal tea by the window (Must Do)'),
        findsOneWidget,
      );

      await tester.scrollUntilVisible(
        find.text('Save Morning Check-In (+15 XP & +1 Treat)'),
        200,
        scrollable: listScrollable,
      );
      await tester.tap(find.text('Save Morning Check-In (+15 XP & +1 Treat)'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      expect(tester.takeException(), isNull);

      final saved = await tester.runAsync(
        () => db.watchTodayMorningCheckIn(DateTime.now()).first,
      );
      expect(saved, isNotNull);
    } finally {
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 50));
      await tester.runAsync(db.close);
    }
  });
}
