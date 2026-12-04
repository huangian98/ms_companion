import 'package:flutter_test/flutter_test.dart';
import 'package:ms_companion/features/companion/companion_logic.dart';
import 'package:ms_companion/features/companion/pet_dialogue_bank.dart';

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
  });
}
