import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/app_database.dart';
import '../../core/layout/foldable_layout.dart';
import '../../core/providers.dart';
import '../exercise/exercise_screen.dart';
import '../heat/heat_banner.dart';
import '../medications/medications_screen.dart';
import '../pacing/pacing_widget.dart';
import '../symptoms/morning_checkin_logic.dart';
import '../symptoms/morning_checkin_screen.dart';
import '../symptoms/symptoms_screen.dart';
import '../vault/vault_screen.dart';
import 'companion_logic.dart';
import 'daily_missions_logic.dart';
import 'interactive_pet_stage.dart';
import 'pet_customize_sheet.dart';

final companionProfileProvider = StreamProvider<CompanionProfile>((ref) {
  return ref.watch(databaseProvider).watchCompanionProfile();
});

final todayMissionsProvider = StreamProvider<List<DailyMission>>((ref) async* {
  final db = ref.watch(databaseProvider);
  final now = DateTime.now();
  await db.ensureTodayMissions(now: now);
  yield* db.watchTodayMissions(now);
});

class CompanionScreen extends ConsumerWidget {
  const CompanionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final companionAsync = ref.watch(companionProfileProvider);
    final flares = ref.watch(flareLogsProvider).value ?? [];
    final checkIns = ref.watch(recentCheckInsProvider).value ?? [];
    final medLogs = ref.watch(recentMedicationLogsProvider).value ?? [];
    final cogTests = ref.watch(symptomCognitiveTestsProvider).value ?? [];
    final exercises = ref.watch(exerciseLogsProvider).value ?? [];
    final careTeam = ref.watch(careTeamProvider).value ?? [];
    final docs = ref.watch(vaultDocsProvider).value ?? [];
    final appts = ref.watch(appointmentsProvider).value ?? [];
    final todayPacing = ref.watch(todayPacingProvider).value;
    final profile = ref.watch(profileStreamProvider).value;
    final missions = ref.watch(todayMissionsProvider).value ?? [];

    final hasActiveFlare = flares.any((f) => f.endDate == null);

    return Scaffold(
      appBar: AppBar(title: const Text('Companion')),
      body: companionAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error loading companion: $e')),
        data: (pet) {
          final species = CompanionSpecies.fromId(pet.petSpecies);
          final level = CompanionLogic.levelFromXp(pet.xp);
          final xpIntoLevel = CompanionLogic.xpIntoCurrentLevel(pet.xp);
          final flareMode = pet.flareCareActive || hasActiveFlare;
          final mood = CompanionLogic.petMoodLabel(
            happiness: pet.happiness,
            flareCareActive: flareMode,
          );

          final takenCount =
              medLogs.where((l) => l.status == 'taken').length;
          final achievements = CompanionLogic.evaluateAchievements(
            checkInCount: checkIns.length,
            medLogsTaken: takenCount,
            maxHydrationMl: todayPacing?.hydrationMl ?? 0,
            hydrationGoalMl: profile?.dailyHydrationGoalMl ?? 2000,
            cognitiveTestCount: cogTests.length,
            exerciseCount: exercises.length,
            flareCount: flares.length,
            flareCareActive: flareMode,
            vaultPreparedCount: careTeam.length + docs.length + appts.length,
            companionLevel: level,
          );
          final unlockedCount = achievements.where((a) => a.unlocked).length;

          return FoldableTwoPane(
            enableTabletop: true,
            startFlex: 5,
            endFlex: 6,
            startChildren: [
              _PetSanctuaryCard(
                pet: pet,
                species: species,
                level: level,
                xpIntoLevel: xpIntoLevel,
                mood: mood,
                flareMode: flareMode,
              ),
            ],
            endChildren: [
              _DailyMissionsCard(
                pet: pet,
                missions: missions,
              ),
              const SizedBox(height: 16),
              _FlareSystemCard(
                pet: pet,
                hasActiveFlare: hasActiveFlare,
                flareMode: flareMode,
              ),
              const SizedBox(height: 16),
              _AchievementsCard(
                achievements: achievements,
                unlockedCount: unlockedCount,
              ),
              const SizedBox(height: 24),
            ],
          );
        },
      ),
    );
  }
}

class _PetSanctuaryCard extends ConsumerStatefulWidget {
  const _PetSanctuaryCard({
    required this.pet,
    required this.species,
    required this.level,
    required this.xpIntoLevel,
    required this.mood,
    required this.flareMode,
  });

  final CompanionProfile pet;
  final CompanionSpecies species;
  final int level;
  final int xpIntoLevel;
  final String mood;
  final bool flareMode;

  @override
  ConsumerState<_PetSanctuaryCard> createState() => _PetSanctuaryCardState();
}

class _PetSanctuaryCardState extends ConsumerState<_PetSanctuaryCard> {
  final _stageKey = GlobalKey<InteractivePetStageState>();

  void _awardPet() {
    ref.read(databaseProvider).awardPettingCare();
  }

  void _awardFeed() {
    if (widget.pet.treats <= 0) return;
    ref.read(databaseProvider).awardCompanionCare(
          xpDelta: 10,
          treatsDelta: -1,
          happinessDelta: 15,
        );
  }

  void _awardRest() {
    ref.read(databaseProvider).awardCompanionCare(
          xpDelta: 5,
          treatsDelta: 0,
          happinessDelta: 0,
          calmDelta: 15,
        );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final pet = widget.pet;
    final species = widget.species;
    final petXpRemaining = CompanionLogic.remainingDailyPetXp(
      earnedToday: pet.dailyPetXpEarned,
      lastPetXpDate: pet.lastPetXpDate,
    );
    final petXpUsed = CompanionLogic.dailyPetXpCap - petXpRemaining;
    final todayMorning = ref.watch(todayMorningCheckInProvider).value;
    final lowSleepOrMorning = todayMorning != null &&
        MorningCheckInLogic.prefersGentleMissions(
          sleepQuality: todayMorning.sleepQuality,
          energyLevel: todayMorning.energyLevel,
          readinessLevel: todayMorning.readinessLevel,
        );

    return Card(
      color: widget.flareMode
          ? scheme.tertiaryContainer.withValues(alpha: 0.45)
          : scheme.primaryContainer.withValues(alpha: 0.35),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${pet.petName} • Lv.${widget.level}',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      Text('${species.displayName} • ${widget.mood}'),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Customize Companion',
                  onPressed: () => showPetCustomizeSheet(context, ref, pet),
                  icon: const Icon(Icons.palette_outlined),
                ),
              ],
            ),
            const SizedBox(height: 12),
            InteractivePetStage(
              key: _stageKey,
              species: species,
              colorTheme: PetColorTheme.fromId(pet.petColor),
              hat: PetHat.fromId(pet.petHat),
              glasses: PetGlasses.fromId(pet.petGlasses),
              neckAccessory: PetNeckAccessory.fromId(pet.petAccessory),
              backdrop: PetBackdrop.fromId(pet.petBackdrop),
              petName: pet.petName,
              happiness: pet.happiness,
              treats: pet.treats,
              flareMode: widget.flareMode,
              heatWarning:
                  ref.watch(currentHeatProvider).value?.isWarning ?? false,
              lowSpoon: ref.watch(lowSpoonModeProvider),
              lowSleepOrMorning: lowSleepOrMorning,
              dailyPetXpRemaining: petXpRemaining,
              onPet: _awardPet,
              onFeed: _awardFeed,
              onRest: _awardRest,
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('XP: ${widget.xpIntoLevel} / 100'),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    'Pet XP today: $petXpUsed / ${CompanionLogic.dailyPetXpCap}',
                    style: Theme.of(context).textTheme.bodySmall,
                    textAlign: TextAlign.end,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            LinearProgressIndicator(value: widget.xpIntoLevel / 100.0),
            const SizedBox(height: 6),
            Text(
              species.flavor,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 10),
            Text('Happiness: ${pet.happiness}%'),
            const SizedBox(height: 4),
            LinearProgressIndicator(value: pet.happiness / 100.0),
            const SizedBox(height: 10),
            Text('Calm & Energy: ${pet.calmEnergy}%'),
            const SizedBox(height: 4),
            LinearProgressIndicator(value: pet.calmEnergy / 100.0),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton.icon(
                  onPressed: pet.treats > 0
                      ? () {
                          _stageKey.currentState?.playFeedAnimation();
                          _awardFeed();
                        }
                      : null,
                  icon: const Icon(Icons.cookie_outlined),
                  label: const Text('Feed Treat'),
                ),
                FilledButton.tonalIcon(
                  onPressed: () {
                    _stageKey.currentState?.playPetAnimation();
                    _awardPet();
                  },
                  icon: const Icon(Icons.favorite_outline),
                  label: const Text('Gentle Pat'),
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    _stageKey.currentState?.playRestAnimation();
                    _awardRest();
                  },
                  icon: const Icon(Icons.bedtime_outlined),
                  label: const Text('Cozy Rest'),
                ),
                ActionChip(
                  avatar: const Icon(Icons.auto_awesome, size: 18),
                  label: const Text('Pep Talk'),
                  onPressed: () =>
                      _stageKey.currentState?.playEncourageAnimation(),
                ),
                ActionChip(
                  avatar: const Icon(Icons.checkroom_outlined, size: 18),
                  label: const Text('Customize'),
                  onPressed: () => showPetCustomizeSheet(context, ref, pet),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DailyMissionsCard extends ConsumerWidget {
  const _DailyMissionsCard({
    required this.pet,
    required this.missions,
  });

  final CompanionProfile pet;
  final List<DailyMission> missions;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final completed = missions.where((m) => m.isCompleted).length;
    final rerollsLeft = DailyMissionsLogic.remainingWeeklyRerolls(
      usedThisWeek: pet.weeklyMissionRerollsUsed,
      lastRerollWeek: pet.lastMissionRerollWeek,
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.auto_awesome_outlined),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Daily Treat Missions',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                const SizedBox(width: 8),
                Chip(label: Text('$completed / ${missions.length}')),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              'Small mood & energy boosters beyond the app — finish one to earn treats!',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                const Icon(Icons.casino_outlined, size: 16),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Weekly rerolls left: $rerollsLeft / ${DailyMissionsLogic.weeklyRerollCap}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              ],
            ),
            const Divider(height: 16),
            if (missions.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: Text('Preparing your cozy missions for today...'),
              )
            else
              ...missions.map((m) {
                final t = DailyMissionsLogic.resolveMission(
                  missionId: m.missionId,
                  customTitle: m.customTitle,
                  customBenefit: m.customBenefit,
                );
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: IconButton(
                    tooltip:
                        m.isCompleted ? 'Completed' : 'Complete & claim treat',
                    icon: Icon(
                      m.isCompleted
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                      color: m.isCompleted ? Colors.teal : null,
                    ),
                    onPressed: m.isCompleted
                        ? null
                        : () => _completeMission(context, ref, m.id),
                  ),
                  title: Text(
                    t.title,
                    style: TextStyle(
                      decoration:
                          m.isCompleted ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  subtitle: Text(
                    '+${t.treatReward} treat(s) • +${t.xpReward} XP — ${t.benefit}',
                  ),
                  trailing: m.isCompleted
                      ? Text(
                          'Done',
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(color: Colors.teal),
                        )
                      : IconButton(
                          tooltip: rerollsLeft > 0
                              ? 'Reroll mission ($rerollsLeft left this week)'
                              : 'No rerolls left this week',
                          icon: const Icon(Icons.refresh),
                          onPressed: rerollsLeft > 0
                              ? () => _rerollMission(context, ref, m.id)
                              : null,
                        ),
                );
              }),
          ],
        ),
      ),
    );
  }

  Future<void> _completeMission(
    BuildContext context,
    WidgetRef ref,
    int missionRowId,
  ) async {
    final completed =
        await ref.read(databaseProvider).completeDailyMission(missionRowId);
    if (completed != null && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Mission complete! +${completed.treatReward} treat(s) & +${completed.xpReward} XP',
          ),
        ),
      );
    }
  }

  Future<void> _rerollMission(
    BuildContext context,
    WidgetRef ref,
    int missionRowId,
  ) async {
    final ok = await ref.read(databaseProvider).rerollDailyMission(missionRowId);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            ok
                ? 'Swapped for a fresh mission!'
                : 'All 5 weekly mission rerolls used — resets Monday.',
          ),
        ),
      );
    }
  }
}

class _FlareSystemCard extends ConsumerWidget {
  const _FlareSystemCard({
    required this.pet,
    required this.hasActiveFlare,
    required this.flareMode,
  });

  final CompanionProfile pet;
  final bool hasActiveFlare;
  final bool flareMode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lowSpoon = ref.watch(lowSpoonModeProvider);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.shield_outlined),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Gamified Flare Care System',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                Chip(label: Text('${pet.flareShields} Shield(s)')),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              hasActiveFlare
                  ? 'Active flare detected — Flare Shields protect your progress so you can focus on recovery.'
                  : 'Use Flare Care anytime symptoms spike. Self-care quests reward XP & treats without streak pressure.',
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Cozy Flare Care Mode'),
              subtitle: Text(
                hasActiveFlare
                    ? 'Active automatically during an ongoing flare'
                    : 'Gentle pacing mode for ${pet.petName}',
              ),
              value: flareMode,
              onChanged: hasActiveFlare
                  ? null
                  : (v) async {
                      await ref
                          .read(databaseProvider)
                          .updateCompanionProfile(
                            CompanionProfilesCompanion(
                              flareCareActive: Value(v),
                            ),
                          );
                    },
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('High-Contrast Low-Spoon UI'),
              value: lowSpoon,
              onChanged: (v) =>
                  ref.read(lowSpoonModeProvider.notifier).set(v),
            ),
            const Divider(height: 20),
            Text(
              'Zero-Guilt Flare Self-Care Quests',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ActionChip(
                  avatar: const Icon(Icons.water_drop_outlined, size: 18),
                  label: const Text('Sip Cool Water (+10 XP)'),
                  onPressed: () => _completeQuest(
                    context,
                    ref,
                    'Hydration quest complete! +10 XP & +1 treat',
                  ),
                ),
                ActionChip(
                  avatar: const Icon(Icons.self_improvement, size: 18),
                  label: const Text('Rest Without Guilt (+10 XP)'),
                  onPressed: () => _completeQuest(
                    context,
                    ref,
                    'Rest quest complete! +10 XP & +1 treat',
                  ),
                ),
                ActionChip(
                  avatar: const Icon(Icons.ac_unit, size: 18),
                  label: const Text('Cool Down Break (+10 XP)'),
                  onPressed: () => _completeQuest(
                    context,
                    ref,
                    'Cooling quest complete! +10 XP & +1 treat',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _completeQuest(
    BuildContext context,
    WidgetRef ref,
    String message,
  ) async {
    await ref.read(databaseProvider).awardCompanionCare(
          xpDelta: 10,
          treatsDelta: 1,
          happinessDelta: 5,
          calmDelta: 10,
        );
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    }
  }
}

class _AchievementsCard extends StatelessWidget {
  const _AchievementsCard({
    required this.achievements,
    required this.unlockedCount,
  });

  final List<AchievementStatus> achievements;
  final int unlockedCount;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    'Achievements',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                const SizedBox(width: 8),
                Chip(label: Text('$unlockedCount / ${achievements.length}')),
              ],
            ),
            const SizedBox(height: 8),
            ...achievements.map(
              (a) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  a.unlocked ? Icons.emoji_events : Icons.lock_outline,
                  color: a.unlocked
                      ? Theme.of(context).colorScheme.secondary
                      : Colors.grey,
                ),
                title: Text(a.title),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(a.description),
                    const SizedBox(height: 4),
                    LinearProgressIndicator(
                      value: a.target > 0
                          ? (a.progress / a.target).clamp(0.0, 1.0)
                          : 0,
                    ),
                  ],
                ),
                trailing: Text(
                  a.unlocked ? 'Unlocked' : '${a.progress}/${a.target}',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
