import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:ms_companion/core/database/app_database.dart';
import 'package:ms_companion/features/companion/daily_missions_logic.dart';

void main() {
  group('DailyMissionsLogic', () {
    test('catalog includes diverse wellbeing & joyful missions with unique IDs',
        () {
      final ids = DailyMissionsLogic.catalog.map((m) => m.id).toSet();
      expect(ids.length, DailyMissionsLogic.catalog.length);
      expect(DailyMissionsLogic.catalog.length, greaterThanOrEqualTo(20));

      for (final requiredId in [
        'drink_water',
        'express_gratitude',
        'random_kindness',
        'read_seals',
        'cat_video',
        'plan_weekend',
        'say_no_guilt_free',
        'defer_nice_to_do',
        'good_enough_chore',
        'guilt_free_shortcut',
      ]) {
        expect(ids, contains(requiredId));
      }

      for (final m in DailyMissionsLogic.catalog) {
        expect(m.treatReward, greaterThanOrEqualTo(1));
        expect(m.xpReward, greaterThanOrEqualTo(10));
      }
    });

    test('computes Monday weekKey and enforces 5 weekly rerolls with Monday reset',
        () {
      // Dec 4, 2026 is a Friday; its Monday is Nov 30, 2026.
      final friday = DateTime(2026, 12, 4, 15, 0);
      final sunday = DateTime(2026, 12, 6, 21, 0);
      final nextMonday = DateTime(2026, 12, 7, 8, 0);

      expect(DailyMissionsLogic.weekKey(friday), '2026-11-30');
      expect(DailyMissionsLogic.weekKey(sunday), '2026-11-30');
      expect(DailyMissionsLogic.weekKey(nextMonday), '2026-12-07');

      expect(
        DailyMissionsLogic.remainingWeeklyRerolls(
          usedThisWeek: 3,
          lastRerollWeek: '2026-11-30',
          now: sunday,
        ),
        2,
      );
      expect(
        DailyMissionsLogic.remainingWeeklyRerolls(
          usedThisWeek: 5,
          lastRerollWeek: '2026-11-30',
          now: nextMonday,
        ),
        5,
      );

      final allowed = DailyMissionsLogic.consumeWeeklyReroll(
        usedThisWeek: 4,
        lastRerollWeek: '2026-11-30',
        now: friday,
      );
      expect(allowed.allowed, isTrue);
      expect(allowed.newUsed, 5);
      expect(allowed.currentWeekKey, '2026-11-30');

      final blocked = DailyMissionsLogic.consumeWeeklyReroll(
        usedThisWeek: 5,
        lastRerollWeek: '2026-11-30',
        now: sunday,
      );
      expect(blocked.allowed, isFalse);
      expect(blocked.newUsed, 5);

      final resetNextWeek = DailyMissionsLogic.consumeWeeklyReroll(
        usedThisWeek: 5,
        lastRerollWeek: '2026-11-30',
        now: nextMonday,
      );
      expect(resetNextWeek.allowed, isTrue);
      expect(resetNextWeek.newUsed, 1);
      expect(resetNextWeek.currentWeekKey, '2026-12-07');
    });

    test('picks distinct daily missions and avoids excluded IDs on reroll', () {
      final date = DateTime(2026, 12, 4);
      final firstPick = DailyMissionsLogic.pickDailyMissions(date: date);
      final secondPick = DailyMissionsLogic.pickDailyMissions(date: date);

      expect(firstPick, hasLength(3));
      expect(firstPick.map((m) => m.id).toSet(), hasLength(3));
      expect(firstPick.map((m) => m.id).toList(),
          secondPick.map((m) => m.id).toList());

      final excluded = firstPick.map((m) => m.id).toSet();
      final replacement = DailyMissionsLogic.pickReplacementMission(
        excludedIds: excluded,
        rng: math.Random(42),
      );
      expect(excluded, isNot(contains(replacement.id)));
    });
  });

  group('DailyMissions DB persistence', () {
    test('creates 3 missions/day, rewards treats once, and caps rerolls at 5/week',
        () async {
      final db = AppDatabase.inMemory();
      await db.ensureDefaults();

      final friday = DateTime(2026, 12, 4, 12, 0);
      await db.ensureTodayMissions(now: friday);
      await db.ensureTodayMissions(now: friday); // idempotent

      final initialMissions = await db.watchTodayMissions(friday).first;
      expect(initialMissions, hasLength(3));

      final initialPet = await db.getCompanionProfile();
      final firstTemplate = DailyMissionsLogic.templateById(
        initialMissions.first.missionId,
      );

      final granted = await db.completeDailyMission(
        initialMissions.first.id,
        now: friday,
      );
      expect(granted?.id, firstTemplate.id);

      // Completing the same mission a second time awards nothing.
      final duplicateGrant = await db.completeDailyMission(
        initialMissions.first.id,
        now: friday,
      );
      expect(duplicateGrant, isNull);

      final petAfterComplete = await db.getCompanionProfile();
      expect(petAfterComplete.treats,
          initialPet.treats + firstTemplate.treatReward);
      expect(petAfterComplete.xp, initialPet.xp + firstTemplate.xpReward);

      // Cannot reroll an already completed mission.
      expect(
        await db.rerollDailyMission(initialMissions.first.id, now: friday),
        isFalse,
      );

      // Use all 5 weekly rerolls on the 2nd mission slot.
      var targetId = initialMissions[1].id;
      var previousMissionId = initialMissions[1].missionId;
      for (var i = 0; i < 5; i++) {
        final ok = await db.rerollDailyMission(
          targetId,
          now: friday,
          rng: math.Random(i + 1),
        );
        expect(ok, isTrue);
        final rows = await db.watchTodayMissions(friday).first;
        final updated = rows.firstWhere((r) => r.id == targetId);
        expect(updated.missionId, isNot(previousMissionId));
        previousMissionId = updated.missionId;
      }

      // 6th reroll in the same week is blocked.
      expect(
        await db.rerollDailyMission(targetId, now: friday),
        isFalse,
      );

      // Next Monday resets the weekly reroll allowance back to 5.
      final nextMonday = DateTime(2026, 12, 7, 9, 0);
      await db.ensureTodayMissions(now: nextMonday);
      final mondayMissions = await db.watchTodayMissions(nextMonday).first;
      expect(mondayMissions, hasLength(3));
      expect(
        await db.rerollDailyMission(mondayMissions.first.id, now: nextMonday),
        isTrue,
      );
      final petNextWeek = await db.getCompanionProfile();
      expect(petNextWeek.weeklyMissionRerollsUsed, 1);
      expect(petNextWeek.lastMissionRerollWeek, '2026-12-07');

      await db.close();
    });
  });
}
