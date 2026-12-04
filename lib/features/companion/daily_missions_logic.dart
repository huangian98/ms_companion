import 'dart:math' as math;

import 'companion_logic.dart';

enum MissionCategory {
  hydration('Hydration & Relief'),
  connection('Kindness & Connection'),
  joy('Playful Joy'),
  mindfulness('Mindful Calm');

  const MissionCategory(this.label);
  final String label;
}

class DailyMissionTemplate {
  const DailyMissionTemplate({
    required this.id,
    required this.title,
    required this.benefit,
    required this.category,
    this.treatReward = 1,
    this.xpReward = 10,
  });

  final String id;
  final String title;
  final String benefit;
  final MissionCategory category;
  final int treatReward;
  final int xpReward;
}

/// Evidence-informed everyday micro-missions supporting energy, hydration, and mental wellbeing.
class DailyMissionsLogic {
  static const int dailyMissionCount = 3;
  static const int weeklyRerollCap = 5;
  static const String customTodoMissionId = 'todo_custom';

  static const List<DailyMissionTemplate> catalog = [
    // Hydration & Physical Relief
    DailyMissionTemplate(
      id: 'drink_water',
      title: 'Drink a glass of cool water',
      benefit: 'Even mild dehydration can amplify fatigue and brain fog.',
      category: MissionCategory.hydration,
      treatReward: 1,
      xpReward: 10,
    ),
    DailyMissionTemplate(
      id: 'neck_stretch',
      title: 'Do 2 minutes of gentle neck & shoulder rolls',
      benefit: 'Releases muscle tension without taxing your energy budget.',
      category: MissionCategory.hydration,
      treatReward: 1,
      xpReward: 10,
    ),
    DailyMissionTemplate(
      id: 'cool_wrist_rinse',
      title: 'Cool your wrists or face with chilly water',
      benefit: 'Helps keep body heat steady to ease Uhthoff-related sluggishness.',
      category: MissionCategory.hydration,
      treatReward: 1,
      xpReward: 10,
    ),
    DailyMissionTemplate(
      id: 'natural_light',
      title: 'Look toward daylight or a window for 3 minutes',
      benefit: 'Supports circadian alertness and uplifts daytime mood.',
      category: MissionCategory.hydration,
      treatReward: 1,
      xpReward: 10,
    ),
    DailyMissionTemplate(
      id: 'nourishing_snack',
      title: 'Enjoy a simple, nourishing snack',
      benefit: 'Steady nutrition avoids afternoon blood-sugar energy crashes.',
      category: MissionCategory.hydration,
      treatReward: 1,
      xpReward: 10,
    ),
    DailyMissionTemplate(
      id: 'elevate_feet',
      title: 'Rest with your feet up for 10 minutes guilt-free',
      benefit: 'Micro-pacing recovery protects tomorrow’s stamina.',
      category: MissionCategory.hydration,
      treatReward: 1,
      xpReward: 15,
    ),

    // Kindness & Connection
    DailyMissionTemplate(
      id: 'express_gratitude',
      title: 'Express gratitude to someone',
      benefit: 'Sharing appreciation boosts positive affect and social resilience.',
      category: MissionCategory.connection,
      treatReward: 2,
      xpReward: 15,
    ),
    DailyMissionTemplate(
      id: 'random_kindness',
      title: 'Do a random act of kindness',
      benefit: 'Prosocial actions reliably trigger mood-lifting reward pathways.',
      category: MissionCategory.connection,
      treatReward: 2,
      xpReward: 15,
    ),
    DailyMissionTemplate(
      id: 'text_friend',
      title: 'Send a warm meme or quick text to a friend',
      benefit: 'Low-effort connection reduces isolation without draining spoons.',
      category: MissionCategory.connection,
      treatReward: 1,
      xpReward: 10,
    ),
    DailyMissionTemplate(
      id: 'compliment_someone',
      title: 'Give someone a genuine compliment today',
      benefit: 'Brightens both your day and theirs in under a minute.',
      category: MissionCategory.connection,
      treatReward: 1,
      xpReward: 10,
    ),
    DailyMissionTemplate(
      id: 'pet_animal_or_plush',
      title: 'Cuddle a pet, plushie, or cozy blanket for a minute',
      benefit: 'Soothing tactile comfort lowers stress arousal.',
      category: MissionCategory.connection,
      treatReward: 1,
      xpReward: 10,
    ),
    DailyMissionTemplate(
      id: 'thank_yourself',
      title: 'Say something kind to yourself out loud',
      benefit: 'Self-compassion buffers chronic-illness frustration and guilt.',
      category: MissionCategory.connection,
      treatReward: 1,
      xpReward: 10,
    ),

    // Playful Joy & Curiosity
    DailyMissionTemplate(
      id: 'read_seals',
      title: 'Read something fun about seals',
      benefit: 'Playful curiosity gives your brain a restorative dopamine break.',
      category: MissionCategory.joy,
      treatReward: 1,
      xpReward: 10,
    ),
    DailyMissionTemplate(
      id: 'cat_video',
      title: 'Watch a cute cat video',
      benefit: 'Lighthearted laughter reduces cortisol and eases mental fatigue.',
      category: MissionCategory.joy,
      treatReward: 1,
      xpReward: 10,
    ),
    DailyMissionTemplate(
      id: 'plan_weekend',
      title: 'Plan or daydream a cozy weekend trip',
      benefit: 'Anticipating future enjoyment lifts mood and hope.',
      category: MissionCategory.joy,
      treatReward: 2,
      xpReward: 15,
    ),
    DailyMissionTemplate(
      id: 'favorite_song',
      title: 'Listen to one favorite feel-good song',
      benefit: 'Music engages emotion regulation and gentle energy boost.',
      category: MissionCategory.joy,
      treatReward: 1,
      xpReward: 10,
    ),
    DailyMissionTemplate(
      id: 'doodle_something',
      title: 'Doodle something silly on scrap paper for 2 minutes',
      benefit: 'Brief creative play rests goal-directed cognitive load.',
      category: MissionCategory.joy,
      treatReward: 1,
      xpReward: 10,
    ),
    DailyMissionTemplate(
      id: 'nature_fact',
      title: 'Look up a surprising space or ocean fact',
      benefit: 'A quick spark of awe lowers ruminative stress.',
      category: MissionCategory.joy,
      treatReward: 1,
      xpReward: 10,
    ),

    // Mindful Calm
    DailyMissionTemplate(
      id: 'three_breaths',
      title: 'Take 3 slow belly breaths with long exhales',
      benefit: 'Activates parasympathetic calm and steadies heart rate.',
      category: MissionCategory.mindfulness,
      treatReward: 1,
      xpReward: 10,
    ),
    DailyMissionTemplate(
      id: 'three_good_things',
      title: 'Notice 3 small things that feel okay right now',
      benefit: 'Micro-savoring counters fatigue-related negativity bias.',
      category: MissionCategory.mindfulness,
      treatReward: 1,
      xpReward: 15,
    ),
    DailyMissionTemplate(
      id: 'eye_palming',
      title: 'Rest your eyes away from screens for 2 minutes',
      benefit: 'Reduces visual strain and sensory overstimulation.',
      category: MissionCategory.mindfulness,
      treatReward: 1,
      xpReward: 10,
    ),
    DailyMissionTemplate(
      id: 'five_senses',
      title: 'Name 3 soothing sounds or textures around you',
      benefit: 'Gentle sensory grounding quiets anxious thoughts.',
      category: MissionCategory.mindfulness,
      treatReward: 1,
      xpReward: 10,
    ),
    DailyMissionTemplate(
      id: 'cozy_tea',
      title: 'Make a warm mug of herbal tea or decaf comfort drink',
      benefit: 'Mindful warmth encourages a restful pacing pause.',
      category: MissionCategory.mindfulness,
      treatReward: 1,
      xpReward: 10,
    ),
    DailyMissionTemplate(
      id: 'unclench_jaw',
      title: 'Drop your shoulders and unclench your jaw',
      benefit: 'Undoing hidden bracing conserves physical and mental energy.',
      category: MissionCategory.mindfulness,
      treatReward: 1,
      xpReward: 10,
    ),
    // Internal-Focused Coping & Boundaries (Silverman et al., 2024)
    DailyMissionTemplate(
      id: 'say_no_guilt_free',
      title: 'Say no to one non-essential request guilt-free',
      benefit: 'Setting internal boundaries protects energy long-term.',
      category: MissionCategory.mindfulness,
      treatReward: 2,
      xpReward: 15,
    ),
    DailyMissionTemplate(
      id: 'defer_nice_to_do',
      title: 'Move one non-urgent task to tomorrow intentionally',
      benefit: 'Prioritizing & deferring prevents boom-and-bust crashes.',
      category: MissionCategory.mindfulness,
      treatReward: 1,
      xpReward: 15,
    ),
    DailyMissionTemplate(
      id: 'good_enough_chore',
      title: 'Pick "good enough" over perfect on one chore today',
      benefit: 'Letting go of perfectionism frees mental and physical stamina.',
      category: MissionCategory.mindfulness,
      treatReward: 1,
      xpReward: 15,
    ),
    DailyMissionTemplate(
      id: 'guilt_free_shortcut',
      title: 'Use an energy-saving shortcut without guilt today',
      benefit: 'Adapting how you do a task sustains independence.',
      category: MissionCategory.hydration,
      treatReward: 1,
      xpReward: 15,
    ),
  ];

  static DailyMissionTemplate templateById(String id) {
    return catalog.firstWhere(
      (m) => m.id == id,
      orElse: () => catalog.first,
    );
  }

  /// Resolves either a user-supplied Morning Check-In to-do or a catalog mission.
  static DailyMissionTemplate resolveMission({
    required String missionId,
    String? customTitle,
    String? customBenefit,
  }) {
    final trimmed = customTitle?.trim() ?? '';
    if (missionId == customTodoMissionId && trimmed.isNotEmpty) {
      return DailyMissionTemplate(
        id: customTodoMissionId,
        title: trimmed,
        benefit: (customBenefit?.trim().isNotEmpty ?? false)
            ? customBenefit!.trim()
            : 'From your Morning Check-In to-do list.',
        category: MissionCategory.joy,
        treatReward: 2,
        xpReward: 15,
      );
    }
    return templateById(missionId);
  }

  /// Canonical YYYY-MM-DD key for the Monday starting [dt]'s local calendar week.
  static String weekKey(DateTime dt) {
    final localDay = DateTime(dt.year, dt.month, dt.day);
    final monday = localDay.subtract(Duration(days: localDay.weekday - 1));
    return CompanionLogic.dayKey(monday);
  }

  /// Returns remaining reroll chances (out of [weeklyCap]) for [now]'s week.
  static int remainingWeeklyRerolls({
    required int usedThisWeek,
    required String lastRerollWeek,
    DateTime? now,
    int weeklyCap = weeklyRerollCap,
  }) {
    final currentWeek = weekKey(now ?? DateTime.now());
    final used =
        lastRerollWeek == currentWeek ? usedThisWeek.clamp(0, weeklyCap) : 0;
    return (weeklyCap - used).clamp(0, weeklyCap);
  }

  /// Consumes one weekly reroll if any remain for [now]'s week.
  static ({bool allowed, int newUsed, String currentWeekKey}) consumeWeeklyReroll({
    required int usedThisWeek,
    required String lastRerollWeek,
    DateTime? now,
    int weeklyCap = weeklyRerollCap,
  }) {
    final currentWeek = weekKey(now ?? DateTime.now());
    final used =
        lastRerollWeek == currentWeek ? usedThisWeek.clamp(0, weeklyCap) : 0;
    if (used >= weeklyCap) {
      return (allowed: false, newUsed: used, currentWeekKey: currentWeek);
    }
    return (allowed: true, newUsed: used + 1, currentWeekKey: currentWeek);
  }

  /// Picks [count] distinct missions for [date], favoring variety across categories.
  static List<DailyMissionTemplate> pickDailyMissions({
    required DateTime date,
    int count = dailyMissionCount,
    math.Random? rng,
  }) {
    final seed = date.year * 10000 + date.month * 100 + date.day;
    final random = rng ?? math.Random(seed);
    final categories = List<MissionCategory>.from(MissionCategory.values)
      ..shuffle(random);

    final picked = <DailyMissionTemplate>[];
    final usedIds = <String>{};

    // Pass 1: pull one random mission from distinct shuffled categories.
    for (final cat in categories) {
      if (picked.length >= count) break;
      final options = catalog.where((m) => m.category == cat).toList()
        ..shuffle(random);
      if (options.isNotEmpty) {
        final chosen = options.first;
        picked.add(chosen);
        usedIds.add(chosen.id);
      }
    }

    // Pass 2 (if count > MissionCategory.values.length): fill from remaining catalog.
    if (picked.length < count) {
      final remaining = catalog.where((m) => !usedIds.contains(m.id)).toList()
        ..shuffle(random);
      for (final m in remaining) {
        if (picked.length >= count) break;
        picked.add(m);
        usedIds.add(m.id);
      }
    }

    return picked;
  }

  /// Picks a replacement mission not currently present in [excludedIds].
  static DailyMissionTemplate pickReplacementMission({
    required Set<String> excludedIds,
    math.Random? rng,
  }) {
    final random = rng ?? math.Random();
    final candidates =
        catalog.where((m) => !excludedIds.contains(m.id)).toList();
    if (candidates.isEmpty) {
      return catalog[random.nextInt(catalog.length)];
    }
    return candidates[random.nextInt(candidates.length)];
  }

  /// Picks gentler calming, hydration, and soothing joy missions for low-energy days.
  static List<DailyMissionTemplate> pickGentleMissions({
    required Set<String> excludedIds,
    required int count,
    math.Random? rng,
  }) {
    if (count <= 0) return const [];
    final random = rng ?? math.Random();
    final gentlePool = catalog
        .where(
          (m) =>
              !excludedIds.contains(m.id) &&
              (m.category == MissionCategory.mindfulness ||
                  m.category == MissionCategory.hydration ||
                  m.id == 'cat_video' ||
                  m.id == 'read_seals' ||
                  m.id == 'favorite_song' ||
                  m.id == 'guilt_free_shortcut'),
        )
        .toList()
      ..shuffle(random);

    final picked = <DailyMissionTemplate>[];
    final used = Set<String>.from(excludedIds);
    for (final m in gentlePool) {
      if (picked.length >= count) break;
      picked.add(m);
      used.add(m.id);
    }
    if (picked.length < count) {
      final fallback = catalog.where((m) => !used.contains(m.id)).toList()
        ..shuffle(random);
      for (final m in fallback) {
        if (picked.length >= count) break;
        picked.add(m);
      }
    }
    return picked;
  }
}
