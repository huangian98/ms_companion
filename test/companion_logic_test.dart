import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:ms_companion/core/database/app_database.dart';
import 'package:ms_companion/features/companion/companion_logic.dart';
import 'package:ms_companion/features/companion/pet_dialogue_bank.dart';

class _StubRandom implements math.Random {
  _StubRandom(this.fixedDouble);

  double fixedDouble;

  @override
  bool nextBool() => fixedDouble < 0.5;

  @override
  double nextDouble() => fixedDouble;

  @override
  int nextInt(int max) => 0;
}

void main() {
  group('CompanionLogic', () {
    test('calculates level and XP progress accurately', () {
      expect(CompanionLogic.levelFromXp(0), 1);
      expect(CompanionLogic.xpIntoCurrentLevel(0), 0);
      expect(CompanionLogic.levelFromXp(245), 3);
      expect(CompanionLogic.xpIntoCurrentLevel(245), 45);
    });

    test('computes mood label with flare care override', () {
      expect(
        CompanionLogic.petMoodLabel(happiness: 90, flareCareActive: true),
        'Cozy Flare Rest',
      );
      expect(
        CompanionLogic.petMoodLabel(happiness: 85, flareCareActive: false),
        'Radiant',
      );
      expect(
        CompanionLogic.petMoodLabel(happiness: 60, flareCareActive: false),
        'Content',
      );
      expect(
        CompanionLogic.petMoodLabel(happiness: 30, flareCareActive: false),
        'Needs Care',
      );
    });

    test('evaluates all 8 MS-friendly achievements', () {
      final list = CompanionLogic.evaluateAchievements(
        checkInCount: 1,
        medLogsTaken: 5,
        maxHydrationMl: 2000,
        hydrationGoalMl: 2000,
        cognitiveTestCount: 3,
        exerciseCount: 3,
        flareCount: 0,
        flareCareActive: true,
        vaultPreparedCount: 1,
        companionLevel: 3,
      );
      expect(list, hasLength(8));
      expect(list.every((a) => a.unlocked), isTrue);
    });

    test('returns context-aware encouragement messages', () {
      final flareMsg = CompanionLogic.encouragementFor(
        flareMode: true,
        heatWarning: false,
        lowSpoon: true,
        index: 0,
      );
      final heatMsg = CompanionLogic.encouragementFor(
        flareMode: false,
        heatWarning: true,
        lowSpoon: false,
        index: 0,
      );
      final petMsg = CompanionLogic.encouragementFor(
        flareMode: false,
        heatWarning: false,
        lowSpoon: false,
        trigger: 'pet',
        index: 1,
      );
      expect(flareMsg.toLowerCase(), contains('flare'));
      expect(heatMsg.toLowerCase(), contains('cool'));
      expect(petMsg, isNotEmpty);
    });

    test('provides 90+ unique research-backed dialogue lines across contexts', () {
      final all = PetDialogueBank.allLines;
      expect(all.length, greaterThanOrEqualTo(90));

      final uniqueTexts = all.map((e) => e.text).toSet();
      expect(uniqueTexts.length, all.length);
      for (final line in all) {
        expect(line.text.trim(), isNotEmpty);
        expect(line.topic.trim(), isNotEmpty);
        expect(line.citation.trim(), isNotEmpty);
      }

      final sleepLine = CompanionLogic.encouragementLineFor(
        flareMode: false,
        heatWarning: false,
        lowSpoon: false,
        lowSleepOrMorning: true,
        index: 0,
      );
      expect(sleepLine.text.toLowerCase(), contains('sleep'));
      expect(sleepLine.citation, isNotEmpty);

      final speciesLine = CompanionLogic.encouragementLineFor(
        flareMode: false,
        heatWarning: false,
        lowSpoon: false,
        species: CompanionSpecies.owl,
        index: PetDialogueBank.generalLines.length,
      );
      expect(speciesLine.text.toLowerCase(), contains('owl'));

      final restLine = CompanionLogic.encouragementLineFor(
        flareMode: false,
        heatWarning: false,
        lowSpoon: false,
        trigger: 'rest',
        index: 1,
      );
      expect(restLine.citation, isNotEmpty);
    });

    test('caps petting XP per calendar day and resets on a new day', () {
      final dec4 = DateTime(2026, 12, 4, 14, 15);
      final dec5 = DateTime(2026, 12, 5, 9, 0);
      expect(CompanionLogic.dayKey(dec4), '2026-12-04');

      expect(
        CompanionLogic.remainingDailyPetXp(
          earnedToday: 10,
          lastPetXpDate: '2026-12-04',
          now: dec4,
        ),
        15,
      );
      // Stale date resets remaining XP back to the full daily cap.
      expect(
        CompanionLogic.remainingDailyPetXp(
          earnedToday: 25,
          lastPetXpDate: '2026-12-03',
          now: dec4,
        ),
        CompanionLogic.dailyPetXpCap,
      );

      final grant1 = CompanionLogic.computePetXpGrant(
        earnedToday: 20,
        lastPetXpDate: '2026-12-04',
        now: dec4,
      );
      expect(grant1.grantedXp, 5);
      expect(grant1.newDailyEarned, 25);

      final grantAtCap = CompanionLogic.computePetXpGrant(
        earnedToday: 25,
        lastPetXpDate: '2026-12-04',
        now: dec4,
      );
      expect(grantAtCap.grantedXp, 0);
      expect(grantAtCap.newDailyEarned, 25);

      final grantNextDay = CompanionLogic.computePetXpGrant(
        earnedToday: 25,
        lastPetXpDate: '2026-12-04',
        now: dec5,
      );
      expect(grantNextDay.grantedXp, 5);
      expect(grantNextDay.newDailyEarned, 5);
      expect(grantNextDay.todayKey, '2026-12-05');
    });

    test('parses all companion species and customization enums with safe fallbacks', () {
      expect(CompanionSpecies.values, hasLength(6));
      expect(CompanionSpecies.fromId('bunny'), CompanionSpecies.bunny);
      expect(CompanionSpecies.fromId('bear'), CompanionSpecies.bear);
      expect(CompanionSpecies.fromId('unknown'), CompanionSpecies.fox);

      expect(PetColorTheme.fromId('lavender'), PetColorTheme.lavender);
      expect(PetColorTheme.fromId('missing'), PetColorTheme.classic);

      expect(PetHat.fromId('crown'), PetHat.crown);
      expect(PetHat.fromId('missing'), PetHat.none);

      expect(PetGlasses.fromId('heart'), PetGlasses.heart);
      expect(PetGlasses.fromId('missing'), PetGlasses.none);

      expect(PetNeckAccessory.fromId('scarf'), PetNeckAccessory.scarf);
      expect(PetNeckAccessory.fromId('missing'), PetNeckAccessory.none);

      expect(PetBackdrop.fromId('cozy_room'), PetBackdrop.cozyRoom);
      expect(PetBackdrop.fromId('missing'), PetBackdrop.meadow);

      const base = PetCustomization();
      final customized = base.copyWith(
        species: CompanionSpecies.bunny,
        colorTheme: PetColorTheme.sakura,
        hat: PetHat.beret,
        glasses: PetGlasses.round,
        neckAccessory: PetNeckAccessory.bowtie,
        backdrop: PetBackdrop.starry,
      );
      expect(customized.species, CompanionSpecies.bunny);
      expect(customized.colorTheme, PetColorTheme.sakura);
      expect(customized.hat, PetHat.beret);
      expect(customized.glasses, PetGlasses.round);
      expect(customized.neckAccessory, PetNeckAccessory.bowtie);
      expect(customized.backdrop, PetBackdrop.starry);
    });

    test('rotates pat message only at 35% threshold and enforces Cozy Sleep limits',
        () async {
      final rng = _StubRandom(0.34);
      expect(CompanionLogic.shouldChangeMessageOnPet(rng), isTrue);
      rng.fixedDouble = 0.35;
      expect(CompanionLogic.shouldChangeMessageOnPet(rng), isFalse);
      rng.fixedDouble = 0.0;
      expect(CompanionLogic.shouldChangeMessageOnPet(rng), isTrue);

      final t0 = DateTime(2026, 12, 4, 10, 0);
      final fresh = CompanionLogic.evaluateCozySleep(
        usedTodayCount: 0,
        lastSleepDate: '',
        lastSleepAt: null,
        now: t0,
      );
      expect(fresh.remainingToday, 2);
      expect(fresh.canSleep, isTrue);
      expect(fresh.canFeed, isTrue);
      expect(fresh.isInCooldown, isFalse);

      // Inside 15m cooldown after 1st sleep: both sleep and feed are locked.
      final at10Min = t0.add(const Duration(minutes: 10));
      final cooledDown = CompanionLogic.evaluateCozySleep(
        usedTodayCount: 1,
        lastSleepDate: '2026-12-04',
        lastSleepAt: t0,
        now: at10Min,
      );
      expect(cooledDown.remainingToday, 1);
      expect(cooledDown.isInCooldown, isTrue);
      expect(cooledDown.cooldownMinutesCeil, 5);
      expect(cooledDown.canSleep, isFalse);
      expect(cooledDown.canFeed, isFalse);

      // After 15m cooldown: 2nd sleep and feed unlock.
      final at15Min = t0.add(const Duration(minutes: 15));
      final unlocked = CompanionLogic.evaluateCozySleep(
        usedTodayCount: 1,
        lastSleepDate: '2026-12-04',
        lastSleepAt: t0,
        now: at15Min,
      );
      expect(unlocked.remainingToday, 1);
      expect(unlocked.isInCooldown, isFalse);
      expect(unlocked.canSleep, isTrue);
      expect(unlocked.canFeed, isTrue);

      // After 2nd sleep and after cooldown: feed unlocks, sleep still locked for the day.
      final at35Min = t0.add(const Duration(minutes: 35));
      final capped = CompanionLogic.evaluateCozySleep(
        usedTodayCount: 2,
        lastSleepDate: '2026-12-04',
        lastSleepAt: at15Min,
        now: at35Min,
      );
      expect(capped.remainingToday, 0);
      expect(capped.isInCooldown, isFalse);
      expect(capped.canSleep, isFalse);
      expect(capped.canFeed, isTrue);

      // Cross-midnight cooldown still respected before resetting daily cap.
      final lateNight = DateTime(2026, 12, 4, 23, 55);
      final earlyMorning = DateTime(2026, 12, 5, 0, 5);
      final crossMidnight = CompanionLogic.evaluateCozySleep(
        usedTodayCount: 2,
        lastSleepDate: '2026-12-04',
        lastSleepAt: lateNight,
        now: earlyMorning,
      );
      expect(crossMidnight.remainingToday, 2);
      expect(crossMidnight.isInCooldown, isTrue);
      expect(crossMidnight.canSleep, isFalse);
      expect(crossMidnight.canFeed, isFalse);

      // Database enforcement for awardCozySleep (+15 XP, 2/day) and feedCompanionTreat.
      final db = AppDatabase.inMemory();
      await db.ensureDefaults();
      try {
        expect(await db.awardCozySleep(now: t0), isTrue);
        var pet = await db.getCompanionProfile();
        expect(pet.xp, 15);
        expect(pet.dailyCozySleepCount, 1);
        expect(await db.awardCozySleep(now: at10Min), isFalse);
        expect(await db.feedCompanionTreat(now: at10Min), isFalse);

        expect(await db.feedCompanionTreat(now: at15Min), isTrue);
        expect(await db.awardCozySleep(now: at15Min), isTrue);
        pet = await db.getCompanionProfile();
        expect(pet.xp, 40); // 15 (sleep1) + 10 (feed) + 15 (sleep2)
        expect(pet.dailyCozySleepCount, 2);

        expect(await db.awardCozySleep(now: t0.add(const Duration(hours: 2))),
            isFalse);
      } finally {
        await db.close();
      }
    });

    test('enforces daily Side Quest cap of 30 XP and 3 treats with next-day reset',
        () async {
      final t0 = DateTime(2026, 12, 4, 12, 0);
      final nextDay = DateTime(2026, 12, 5, 9, 0);

      final freshQuota = CompanionLogic.evaluateSideQuestQuota(
        xpEarnedToday: 0,
        treatsEarnedToday: 0,
        lastSideQuestDate: '',
        now: t0,
      );
      expect(freshQuota.xpRemainingToday, 30);
      expect(freshQuota.treatsRemainingToday, 3);
      expect(freshQuota.canClaim, isTrue);

      final maxedQuota = CompanionLogic.evaluateSideQuestQuota(
        xpEarnedToday: 30,
        treatsEarnedToday: 3,
        lastSideQuestDate: '2026-12-04',
        now: t0,
      );
      expect(maxedQuota.xpRemainingToday, 0);
      expect(maxedQuota.treatsRemainingToday, 0);
      expect(maxedQuota.canClaim, isFalse);

      final resetQuota = CompanionLogic.evaluateSideQuestQuota(
        xpEarnedToday: 30,
        treatsEarnedToday: 3,
        lastSideQuestDate: '2026-12-04',
        now: nextDay,
      );
      expect(resetQuota.xpRemainingToday, 30);
      expect(resetQuota.treatsRemainingToday, 3);
      expect(resetQuota.canClaim, isTrue);

      final db = AppDatabase.inMemory();
      await db.ensureDefaults();
      try {
        for (var i = 0; i < 3; i++) {
          final res = await db.completeSideQuest(now: t0);
          expect(res.grantedXp, 10);
          expect(res.grantedTreats, 1);
        }
        // 4th side quest on the same day is blocked at 30 XP / 3 treats.
        final blocked = await db.completeSideQuest(now: t0);
        expect(blocked.grantedXp, 0);
        expect(blocked.grantedTreats, 0);

        final pet = await db.getCompanionProfile();
        expect(pet.xp, 30);
        expect(pet.treats, 6); // starts at 3 default treats + 3 earned
        expect(pet.dailySideQuestXpEarned, 30);
        expect(pet.dailySideQuestTreatsEarned, 3);

        // Next day resets daily cap cleanly.
        final nextRes = await db.completeSideQuest(now: nextDay);
        expect(nextRes.grantedXp, 10);
        expect(nextRes.grantedTreats, 1);
      } finally {
        await db.close();
      }
    });
  });
}
