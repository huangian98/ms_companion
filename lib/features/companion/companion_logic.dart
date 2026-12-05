import 'dart:math' as math;

import 'pet_dialogue_bank.dart';

enum CompanionSpecies {
  fox('fox', 'Cozy Fox', '🦊', 'Gentle companion who loves cool shade and naps.'),
  otter('otter', 'Calm Otter', '🦦', 'Keeps hydrated and floats smoothly through waves.'),
  owl('owl', 'Wise Owl', '🦉', 'Watches over your focus and quiet rest.'),
  cat('cat', 'Blanket Cat', '🐱', 'Pro at guilt-free cozy naps on flare days.'),
  bunny('bunny', 'Floppy Bunny', '🐰', 'Bouncy ears and soft cloud naps on quiet afternoons.'),
  bear('bear', 'Honey Bear', '🐻', 'Warm cuddly energy who reminds you to pace gently.');

  const CompanionSpecies(this.id, this.displayName, this.emoji, this.flavor);

  final String id;
  final String displayName;
  final String emoji;
  final String flavor;

  static CompanionSpecies fromId(String id) {
    return CompanionSpecies.values.firstWhere(
      (s) => s.id == id,
      orElse: () => CompanionSpecies.fox,
    );
  }
}

enum PetColorTheme {
  classic('classic', 'Classic'),
  peach('peach', 'Peachy Cream'),
  lavender('lavender', 'Dreamy Lavender'),
  mint('mint', 'Matcha Mint'),
  sky('sky', 'Cloud Blue'),
  cocoa('cocoa', 'Warm Cocoa'),
  sakura('sakura', 'Blossom Pink');

  const PetColorTheme(this.id, this.displayName);

  final String id;
  final String displayName;

  static PetColorTheme fromId(String id) {
    return PetColorTheme.values.firstWhere(
      (c) => c.id == id,
      orElse: () => PetColorTheme.classic,
    );
  }
}

enum PetHat {
  none('none', 'None'),
  beanie('beanie', 'Cozy Beanie'),
  bow('bow', 'Ribbon Bow'),
  crown('crown', 'Tiny Crown'),
  sprout('sprout', 'Leaf Sprout'),
  beret('beret', 'Artist Beret');

  const PetHat(this.id, this.displayName);

  final String id;
  final String displayName;

  static PetHat fromId(String id) {
    return PetHat.values.firstWhere(
      (h) => h.id == id,
      orElse: () => PetHat.none,
    );
  }
}

enum PetGlasses {
  none('none', 'None'),
  round('round', 'Round Specs'),
  heart('heart', 'Heart Shades'),
  star('star', 'Star Shades');

  const PetGlasses(this.id, this.displayName);

  final String id;
  final String displayName;

  static PetGlasses fromId(String id) {
    return PetGlasses.values.firstWhere(
      (g) => g.id == id,
      orElse: () => PetGlasses.none,
    );
  }
}

enum PetNeckAccessory {
  none('none', 'None'),
  scarf('scarf', 'Cozy Scarf'),
  bowtie('bowtie', 'Bow Tie'),
  bandana('bandana', 'Bandana'),
  collar('collar', 'Bell Collar');

  const PetNeckAccessory(this.id, this.displayName);

  final String id;
  final String displayName;

  static PetNeckAccessory fromId(String id) {
    return PetNeckAccessory.values.firstWhere(
      (n) => n.id == id,
      orElse: () => PetNeckAccessory.none,
    );
  }
}

enum PetBackdrop {
  meadow('meadow', 'Sunny Meadow'),
  cozyRoom('cozy_room', 'Cozy Room'),
  starry('starry', 'Starry Sky'),
  sakura('sakura', 'Blossom Garden');

  const PetBackdrop(this.id, this.displayName);

  final String id;
  final String displayName;

  static PetBackdrop fromId(String id) {
    return PetBackdrop.values.firstWhere(
      (b) => b.id == id,
      orElse: () => PetBackdrop.meadow,
    );
  }
}

class PetCustomization {
  const PetCustomization({
    this.species = CompanionSpecies.fox,
    this.colorTheme = PetColorTheme.classic,
    this.hat = PetHat.none,
    this.glasses = PetGlasses.none,
    this.neckAccessory = PetNeckAccessory.none,
    this.backdrop = PetBackdrop.meadow,
  });

  final CompanionSpecies species;
  final PetColorTheme colorTheme;
  final PetHat hat;
  final PetGlasses glasses;
  final PetNeckAccessory neckAccessory;
  final PetBackdrop backdrop;

  PetCustomization copyWith({
    CompanionSpecies? species,
    PetColorTheme? colorTheme,
    PetHat? hat,
    PetGlasses? glasses,
    PetNeckAccessory? neckAccessory,
    PetBackdrop? backdrop,
  }) {
    return PetCustomization(
      species: species ?? this.species,
      colorTheme: colorTheme ?? this.colorTheme,
      hat: hat ?? this.hat,
      glasses: glasses ?? this.glasses,
      neckAccessory: neckAccessory ?? this.neckAccessory,
      backdrop: backdrop ?? this.backdrop,
    );
  }
}

class AchievementStatus {
  const AchievementStatus({
    required this.id,
    required this.title,
    required this.description,
    required this.unlocked,
    required this.progress,
    required this.target,
  });

  final String id;
  final String title;
  final String description;
  final bool unlocked;
  final int progress;
  final int target;
}

class CozySleepStatus {
  const CozySleepStatus({
    required this.usedToday,
    required this.remainingToday,
    required this.cooldownRemaining,
    required this.canSleep,
    required this.canFeed,
  });

  final int usedToday;
  final int remainingToday;
  final Duration cooldownRemaining;
  final bool canSleep;
  final bool canFeed;

  bool get isInCooldown => cooldownRemaining > Duration.zero;

  int get cooldownMinutesCeil => cooldownRemaining <= Duration.zero
      ? 0
      : (cooldownRemaining.inSeconds + 59) ~/ 60;
}

class SideQuestStatus {
  const SideQuestStatus({
    required this.xpEarnedToday,
    required this.xpRemainingToday,
    required this.treatsEarnedToday,
    required this.treatsRemainingToday,
    required this.canClaim,
  });

  final int xpEarnedToday;
  final int xpRemainingToday;
  final int treatsEarnedToday;
  final int treatsRemainingToday;
  final bool canClaim;
}

class CompanionLogic {
  static const int dailyPetXpCap = 25;
  static const int petXpPerAction = 5;
  static const double petMessageChangeChance = 0.35;
  static const int dailyCozySleepCap = 2;
  static const int cozySleepXp = 15;
  static const Duration cozySleepCooldown = Duration(minutes: 15);
  static const int dailySideQuestXpCap = 30;
  static const int dailySideQuestTreatCap = 3;
  static const int sideQuestXpReward = 10;
  static const int sideQuestTreatReward = 1;

  /// Returns true with a 35% probability so petting does not rotate dialogue every tap.
  static bool shouldChangeMessageOnPet(math.Random rng) =>
      rng.nextDouble() < petMessageChangeChance;

  /// Evaluates daily Cozy Sleep quota (max 2/day) and 15-minute repeat/feed cooldown.
  static CozySleepStatus evaluateCozySleep({
    required int usedTodayCount,
    required String lastSleepDate,
    required DateTime? lastSleepAt,
    DateTime? now,
  }) {
    final current = now ?? DateTime.now();
    final today = dayKey(current);
    final usedToday = lastSleepDate == today
        ? usedTodayCount.clamp(0, dailyCozySleepCap)
        : 0;
    final remainingToday =
        (dailyCozySleepCap - usedToday).clamp(0, dailyCozySleepCap);

    var cooldownRemaining = Duration.zero;
    if (lastSleepAt != null) {
      final elapsed = current.difference(lastSleepAt);
      if (!elapsed.isNegative && elapsed < cozySleepCooldown) {
        cooldownRemaining = cozySleepCooldown - elapsed;
      }
    }

    final inCooldown = cooldownRemaining > Duration.zero;
    return CozySleepStatus(
      usedToday: usedToday,
      remainingToday: remainingToday,
      cooldownRemaining: cooldownRemaining,
      canSleep: !inCooldown && remainingToday > 0,
      canFeed: !inCooldown,
    );
  }

  /// Evaluates daily Side Quest quota (capped at 30 XP & 3 treats per day).
  static SideQuestStatus evaluateSideQuestQuota({
    required int xpEarnedToday,
    required int treatsEarnedToday,
    required String lastSideQuestDate,
    DateTime? now,
  }) {
    final today = dayKey(now ?? DateTime.now());
    final sameDay = lastSideQuestDate == today;
    final xpUsed = sameDay ? xpEarnedToday.clamp(0, dailySideQuestXpCap) : 0;
    final treatsUsed =
        sameDay ? treatsEarnedToday.clamp(0, dailySideQuestTreatCap) : 0;
    final xpRemaining =
        (dailySideQuestXpCap - xpUsed).clamp(0, dailySideQuestXpCap);
    final treatsRemaining =
        (dailySideQuestTreatCap - treatsUsed).clamp(0, dailySideQuestTreatCap);

    return SideQuestStatus(
      xpEarnedToday: xpUsed,
      xpRemainingToday: xpRemaining,
      treatsEarnedToday: treatsUsed,
      treatsRemainingToday: treatsRemaining,
      canClaim: xpRemaining > 0 || treatsRemaining > 0,
    );
  }

  /// Canonical YYYY-MM-DD local day key used for daily petting XP resets.
  static String dayKey(DateTime dt) {
    final y = dt.year.toString().padLeft(4, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  /// Returns how many XP points from petting remain for [now]'s calendar day.
  static int remainingDailyPetXp({
    required int earnedToday,
    required String lastPetXpDate,
    DateTime? now,
    int dailyCap = dailyPetXpCap,
  }) {
    final todayKey = dayKey(now ?? DateTime.now());
    final usedToday =
        lastPetXpDate == todayKey ? earnedToday.clamp(0, dailyCap) : 0;
    return (dailyCap - usedToday).clamp(0, dailyCap);
  }

  /// Computes the XP awarded for one pet action and the updated daily total.
  static ({int grantedXp, int newDailyEarned, String todayKey})
      computePetXpGrant({
    required int earnedToday,
    required String lastPetXpDate,
    DateTime? now,
    int xpPerPet = petXpPerAction,
    int dailyCap = dailyPetXpCap,
  }) {
    final todayKey = dayKey(now ?? DateTime.now());
    final usedToday =
        lastPetXpDate == todayKey ? earnedToday.clamp(0, dailyCap) : 0;
    final remaining = (dailyCap - usedToday).clamp(0, dailyCap);
    final granted = xpPerPet.clamp(0, remaining);
    return (
      grantedXp: granted,
      newDailyEarned: usedToday + granted,
      todayKey: todayKey,
    );
  }

  static int levelFromXp(int xp) => 1 + (xp < 0 ? 0 : xp ~/ 100);

  static int xpIntoCurrentLevel(int xp) => xp < 0 ? 0 : xp % 100;

  static String petMoodLabel({
    required int happiness,
    required bool flareCareActive,
  }) {
    if (flareCareActive) return 'Cozy Flare Rest';
    if (happiness >= 80) return 'Radiant';
    if (happiness >= 50) return 'Content';
    return 'Needs Care';
  }

  /// Returns a structured research-backed dialogue line with topic & citation.
  static PetDialogueLine encouragementLineFor({
    required bool flareMode,
    required bool heatWarning,
    required bool lowSpoon,
    bool lowSleepOrMorning = false,
    CompanionSpecies? species,
    String trigger = 'general',
    int index = 0,
  }) {
    return PetDialogueBank.pickLine(
      flareMode: flareMode,
      heatWarning: heatWarning,
      lowSpoon: lowSpoon,
      lowSleepOrMorning: lowSleepOrMorning,
      species: species,
      trigger: trigger,
      index: index,
    );
  }

  /// Returns context-aware words of encouragement and motivation for MS self-care.
  static String encouragementFor({
    required bool flareMode,
    required bool heatWarning,
    required bool lowSpoon,
    bool lowSleepOrMorning = false,
    CompanionSpecies? species,
    String trigger = 'general',
    int index = 0,
  }) {
    return encouragementLineFor(
      flareMode: flareMode,
      heatWarning: heatWarning,
      lowSpoon: lowSpoon,
      lowSleepOrMorning: lowSleepOrMorning,
      species: species,
      trigger: trigger,
      index: index,
    ).text;
  }

  /// Evaluates 8 MS-friendly wellness & pacing achievements.
  static List<AchievementStatus> evaluateAchievements({
    required int checkInCount,
    required int medLogsTaken,
    required int maxHydrationMl,
    required int hydrationGoalMl,
    required int cognitiveTestCount,
    required int exerciseCount,
    required int flareCount,
    required bool flareCareActive,
    required int vaultPreparedCount,
    required int companionLevel,
  }) {
    final safeGoal = hydrationGoalMl > 0 ? hydrationGoalMl : 2000;
    return [
      AchievementStatus(
        id: 'first_check_in',
        title: 'First Check-In',
        description: 'Complete your first 1-tap symptom & wellbeing check-in.',
        unlocked: checkInCount >= 1,
        progress: checkInCount.clamp(0, 1),
        target: 1,
      ),
      AchievementStatus(
        id: 'steady_routine',
        title: 'Steady Routine',
        description: 'Log 5 medication doses on schedule.',
        unlocked: medLogsTaken >= 5,
        progress: medLogsTaken.clamp(0, 5),
        target: 5,
      ),
      AchievementStatus(
        id: 'hydration_hero',
        title: 'Hydration Hero',
        description: 'Reach your daily hydration goal ($safeGoal mL).',
        unlocked: maxHydrationMl >= safeGoal,
        progress: maxHydrationMl.clamp(0, safeGoal),
        target: safeGoal,
      ),
      AchievementStatus(
        id: 'brain_fog_tracker',
        title: 'Brain Fog Tracker',
        description: 'Record 3 cognitive function checks.',
        unlocked: cognitiveTestCount >= 3,
        progress: cognitiveTestCount.clamp(0, 3),
        target: 3,
      ),
      AchievementStatus(
        id: 'gentle_mover',
        title: 'Gentle Mover',
        description: 'Complete 3 MS-friendly exercise or mobility sessions.',
        unlocked: exerciseCount >= 3,
        progress: exerciseCount.clamp(0, 3),
        target: 3,
      ),
      AchievementStatus(
        id: 'flare_warrior',
        title: 'Flare Warrior',
        description: 'Use Flare Care mode or log a flare with gentle pacing.',
        unlocked: flareCount >= 1 || flareCareActive,
        progress: (flareCount >= 1 || flareCareActive) ? 1 : 0,
        target: 1,
      ),
      AchievementStatus(
        id: 'prepared_patient',
        title: 'Prepared Patient',
        description: 'Add a care team contact, vault document, or appointment.',
        unlocked: vaultPreparedCount >= 1,
        progress: vaultPreparedCount.clamp(0, 1),
        target: 1,
      ),
      AchievementStatus(
        id: 'best_friends',
        title: 'Best Friends',
        description: 'Reach Companion Level 3 together.',
        unlocked: companionLevel >= 3,
        progress: companionLevel.clamp(0, 3),
        target: 3,
      ),
    ];
  }
}
