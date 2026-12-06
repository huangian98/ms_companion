import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/app_database.dart';
import '../../core/layout/foldable_layout.dart';
import '../../core/providers.dart';
import '../../core/theme/ui_components.dart';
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
  final now = ref.watch(localDayProvider);
  await db.ensureTodayMissions(now: now);
  yield* db.watchTodayMissions(now);
});

class CompanionScreen extends ConsumerWidget {
  const CompanionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final companionAsync = ref.watch(companionProfileProvider);
    final hasActiveFlare = ref.watch(
      flareLogsProvider.select(
        (flares) => (flares.value ?? const <FlareLog>[]).any(
          (f) => f.endDate == null,
        ),
      ),
    );
    final missions = ref.watch(todayMissionsProvider).value ?? [];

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

          return _CompanionBody(
            pet: pet,
            species: species,
            level: level,
            xpIntoLevel: xpIntoLevel,
            mood: mood,
            flareMode: flareMode,
            hasActiveFlare: hasActiveFlare,
            missions: missions,
          );
        },
      ),
    );
  }
}

class _CompanionBody extends ConsumerStatefulWidget {
  const _CompanionBody({
    required this.pet,
    required this.species,
    required this.level,
    required this.xpIntoLevel,
    required this.mood,
    required this.flareMode,
    required this.hasActiveFlare,
    required this.missions,
  });

  final CompanionProfile pet;
  final CompanionSpecies species;
  final int level;
  final int xpIntoLevel;
  final String mood;
  final bool flareMode;
  final bool hasActiveFlare;
  final List<DailyMission> missions;

  @override
  ConsumerState<_CompanionBody> createState() => _CompanionBodyState();
}

class _CompanionBodyState extends ConsumerState<_CompanionBody> {
  final _stageKey = GlobalKey<InteractivePetStageState>();
  Timer? _cooldownTimer;

  @override
  void dispose() {
    _cooldownTimer?.cancel();
    super.dispose();
  }

  void _syncCooldownTimer(bool inCooldown) {
    if (inCooldown && _cooldownTimer == null) {
      _cooldownTimer = Timer.periodic(const Duration(seconds: 30), (_) {
        if (mounted) setState(() {});
      });
    } else if (!inCooldown && _cooldownTimer != null) {
      _cooldownTimer?.cancel();
      _cooldownTimer = null;
    }
  }

  void _awardPet() {
    ref.read(databaseProvider).awardPettingCare();
  }

  Future<void> _awardFeed() async {
    final fed = await ref.read(databaseProvider).feedCompanionTreat();
    if (!fed && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Resting right now — feeding unlocks after cozy sleep!'),
        ),
      );
    }
  }

  Future<void> _awardRest() async {
    final rested = await ref.read(databaseProvider).awardCozySleep();
    if (rested) {
      _stageKey.currentState?.playRestAnimation();
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Cozy sleep is unavailable right now.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final pet = widget.pet;
    final sleepStatus = CompanionLogic.evaluateCozySleep(
      usedTodayCount: pet.dailyCozySleepCount,
      lastSleepDate: pet.lastCozySleepDate,
      lastSleepAt: pet.lastCozySleepAt,
    );
    _syncCooldownTimer(sleepStatus.isInCooldown);

    final layout = FoldableLayoutInfo.of(context);
    final stageHeight = layout.isDualPane ? 240.0 : 176.0;

    return FoldableTwoPane(
      enableTabletop: true,
      startFlex: 5,
      endFlex: 6,
      compactStickyHeader: _StickyPetStageCard(
        key: const ValueKey('companion-sticky-pet-header'),
        stageKey: _stageKey,
        pet: pet,
        species: widget.species,
        level: widget.level,
        mood: widget.mood,
        flareMode: widget.flareMode,
        sleepStatus: sleepStatus,
        stageHeight: stageHeight,
        onPet: _awardPet,
        onFeed: _awardFeed,
        onRest: _awardRest,
      ),
      startChildren: [
        _PetStatusAndActionsCard(
          stageKey: _stageKey,
          pet: pet,
          species: widget.species,
          xpIntoLevel: widget.xpIntoLevel,
          flareMode: widget.flareMode,
          sleepStatus: sleepStatus,
          onPet: _awardPet,
          onFeed: _awardFeed,
          onRest: _awardRest,
        ),
      ],
      endChildren: [
        _DailyMissionsCard(
          pet: pet,
          missions: widget.missions,
        ),
        const SizedBox(height: 16),
        _FlareSystemCard(
          pet: pet,
          hasActiveFlare: widget.hasActiveFlare,
          flareMode: widget.flareMode,
        ),
        const SizedBox(height: 16),
        _AchievementsSection(
          level: widget.level,
          flareMode: widget.flareMode,
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}

class _StickyPetStageCard extends ConsumerWidget {
  const _StickyPetStageCard({
    super.key,
    required this.stageKey,
    required this.pet,
    required this.species,
    required this.level,
    required this.mood,
    required this.flareMode,
    required this.sleepStatus,
    required this.stageHeight,
    required this.onPet,
    required this.onFeed,
    required this.onRest,
  });

  final GlobalKey<InteractivePetStageState> stageKey;
  final CompanionProfile pet;
  final CompanionSpecies species;
  final int level;
  final String mood;
  final bool flareMode;
  final CozySleepStatus sleepStatus;
  final double stageHeight;
  final VoidCallback onPet;
  final VoidCallback onFeed;
  final VoidCallback onRest;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final petXpRemaining = CompanionLogic.remainingDailyPetXp(
      earnedToday: pet.dailyPetXpEarned,
      lastPetXpDate: pet.lastPetXpDate,
    );
    final todayMorning = ref.watch(todayMorningCheckInProvider).value;
    final lowSleepOrMorning = todayMorning != null &&
        MorningCheckInLogic.prefersGentleMissions(
          sleepQuality: todayMorning.sleepQuality,
          energyLevel: todayMorning.energyLevel,
          readinessLevel: todayMorning.readinessLevel,
        );
    final isCompact = stageHeight < 210;

    return Card(
      margin: EdgeInsets.zero,
      color: flareMode
          ? scheme.tertiaryContainer.withValues(alpha: 0.42)
          : scheme.primaryContainer.withValues(alpha: 0.34),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(
          color: flareMode
              ? scheme.tertiary.withValues(alpha: 0.35)
              : scheme.primary.withValues(alpha: 0.25),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(isCompact ? 10 : 14),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                IconBadge(
                  icon: Icons.pets_outlined,
                  size: isCompact ? 34 : 40,
                  iconSize: isCompact ? 18 : 20,
                  backgroundColor: flareMode
                      ? scheme.tertiaryContainer
                      : scheme.primaryContainer,
                  iconColor: flareMode
                      ? scheme.onTertiaryContainer
                      : scheme.onPrimaryContainer,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${pet.petName} • Lv.$level',
                        style: isCompact
                            ? Theme.of(context).textTheme.titleMedium
                            : Theme.of(context).textTheme.titleLarge,
                      ),
                      Text(
                        '${species.displayName} • $mood',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                IconButton.filledTonal(
                  tooltip: 'Customize Companion',
                  visualDensity: VisualDensity.compact,
                  onPressed: () => showPetCustomizeSheet(context, ref, pet),
                  icon: const Icon(Icons.palette_outlined),
                ),
              ],
            ),
            SizedBox(height: isCompact ? 6 : 10),
            InteractivePetStage(
              key: stageKey,
              species: species,
              colorTheme: PetColorTheme.fromId(pet.petColor),
              hat: PetHat.fromId(pet.petHat),
              glasses: PetGlasses.fromId(pet.petGlasses),
              neckAccessory: PetNeckAccessory.fromId(pet.petAccessory),
              backdrop: PetBackdrop.fromId(pet.petBackdrop),
              petName: pet.petName,
              happiness: pet.happiness,
              treats: pet.treats,
              flareMode: flareMode,
              heatWarning:
                  ref.watch(currentHeatProvider).value?.isWarning ?? false,
              lowSpoon: ref.watch(lowSpoonModeProvider),
              lowSleepOrMorning: lowSleepOrMorning,
              dailyPetXpRemaining: petXpRemaining,
              stageHeight: stageHeight,
              showTreatBar: false,
              canFeed: sleepStatus.canFeed,
              feedCooldownMinutes: sleepStatus.cooldownMinutesCeil,
              onPet: onPet,
              onFeed: onFeed,
              onRest: onRest,
            ),
          ],
        ),
      ),
    );
  }
}

class _PetStatusAndActionsCard extends ConsumerWidget {
  const _PetStatusAndActionsCard({
    required this.stageKey,
    required this.pet,
    required this.species,
    required this.xpIntoLevel,
    required this.flareMode,
    required this.sleepStatus,
    required this.onPet,
    required this.onFeed,
    required this.onRest,
  });

  final GlobalKey<InteractivePetStageState> stageKey;
  final CompanionProfile pet;
  final CompanionSpecies species;
  final int xpIntoLevel;
  final bool flareMode;
  final CozySleepStatus sleepStatus;
  final VoidCallback onPet;
  final VoidCallback onFeed;
  final VoidCallback onRest;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final petXpRemaining = CompanionLogic.remainingDailyPetXp(
      earnedToday: pet.dailyPetXpEarned,
      lastPetXpDate: pet.lastPetXpDate,
    );
    final petXpUsed = CompanionLogic.dailyPetXpCap - petXpRemaining;

    final feedLabel = !sleepStatus.canFeed
        ? 'Sleeping (${sleepStatus.cooldownMinutesCeil}m)'
        : 'Feed Treat (${pet.treats})';
    final sleepLabel = sleepStatus.isInCooldown
        ? 'Cozy Sleep (${sleepStatus.cooldownMinutesCeil}m)'
        : sleepStatus.remainingToday <= 0
            ? 'Cozy Sleep (0/${CompanionLogic.dailyCozySleepCap} left)'
            : 'Cozy Sleep (${sleepStatus.remainingToday}/${CompanionLogic.dailyCozySleepCap})';

    return Card(
      color: flareMode
          ? scheme.tertiaryContainer.withValues(alpha: 0.3)
          : scheme.primaryContainer.withValues(alpha: 0.22),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('XP: $xpIntoLevel / 100'),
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
            LinearProgressIndicator(value: xpIntoLevel / 100.0),
            const SizedBox(height: 6),
            Text(
              species.flavor,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 10),
            Text('Happiness: ${pet.happiness}%'),
            const SizedBox(height: 4),
            LinearProgressIndicator(
              value: pet.happiness / 100.0,
              color: scheme.secondary,
            ),
            const SizedBox(height: 10),
            Text('Calm & Energy: ${pet.calmEnergy}%'),
            const SizedBox(height: 4),
            LinearProgressIndicator(
              value: pet.calmEnergy / 100.0,
              color: scheme.tertiary,
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton.icon(
                  onPressed: pet.treats > 0 && sleepStatus.canFeed
                      ? () {
                          stageKey.currentState?.playFeedAnimation();
                          onFeed();
                        }
                      : null,
                  icon: const Icon(Icons.cookie_outlined),
                  label: Text(feedLabel),
                ),
                FilledButton.tonalIcon(
                  onPressed: () {
                    stageKey.currentState?.playPetAnimation();
                    onPet();
                  },
                  icon: const Icon(Icons.favorite_outline),
                  label: const Text('Gentle Pat'),
                ),
                OutlinedButton.icon(
                  onPressed: sleepStatus.canSleep ? onRest : null,
                  icon: const Icon(Icons.bedtime_outlined),
                  label: Text(sleepLabel),
                ),
                ActionChip(
                  avatar: const Icon(Icons.auto_awesome, size: 18),
                  label: const Text('Pep Talk'),
                  onPressed: () =>
                      stageKey.currentState?.playEncourageAnimation(),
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
            SectionHeading(
              title: 'Daily Treat Missions',
              icon: Icons.auto_awesome_outlined,
              trailing: MetricPill(
                label: '$completed / ${missions.length}',
                backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                foregroundColor:
                    Theme.of(context).colorScheme.onPrimaryContainer,
              ),
            ),
            const SizedBox(height: 6),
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
    final scheme = Theme.of(context).colorScheme;
    final lowSpoon = ref.watch(lowSpoonModeProvider);
    final sideQuestQuota = CompanionLogic.evaluateSideQuestQuota(
      xpEarnedToday: pet.dailySideQuestXpEarned,
      treatsEarnedToday: pet.dailySideQuestTreatsEarned,
      lastSideQuestDate: pet.lastSideQuestDate,
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeading(
              title: 'Gamified Flare Care System',
              icon: Icons.shield_outlined,
              badgeColor: scheme.tertiaryContainer,
              iconColor: scheme.onTertiaryContainer,
              trailing: MetricPill(
                label: '${pet.flareShields} Shield(s)',
                backgroundColor: scheme.tertiaryContainer,
                foregroundColor: scheme.onTertiaryContainer,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              hasActiveFlare
                  ? 'Active flare detected — Flare Shields protect your progress so you can focus on recovery.'
                  : 'Use Flare Care anytime symptoms spike. Self-care keeps your progress safe without streak pressure.',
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
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: scheme.outlineVariant.withValues(alpha: 0.4),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Side Quests',
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ),
                      MetricPill(
                        label:
                            '${sideQuestQuota.xpEarnedToday}/${CompanionLogic.dailySideQuestXpCap} XP • ${sideQuestQuota.treatsEarnedToday}/${CompanionLogic.dailySideQuestTreatCap} treats',
                        backgroundColor: sideQuestQuota.canClaim
                            ? scheme.secondaryContainer
                            : scheme.surfaceContainerHighest,
                        foregroundColor: sideQuestQuota.canClaim
                            ? scheme.onSecondaryContainer
                            : scheme.onSurfaceVariant,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    sideQuestQuota.canClaim
                        ? 'Quick gentle boosts (up to 30 XP & 3 treats daily).'
                        : 'Daily Side Quest cap reached (30 XP & 3 treats) — resets tomorrow!',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ActionChip(
                        avatar: const Icon(Icons.water_drop_outlined, size: 18),
                        label: const Text('Sip Cool Water (+10 XP)'),
                        onPressed: sideQuestQuota.canClaim
                            ? () => _completeQuest(
                                  context,
                                  ref,
                                  'Hydration side quest complete!',
                                )
                            : null,
                      ),
                      ActionChip(
                        avatar: const Icon(Icons.self_improvement, size: 18),
                        label: const Text('Rest Without Guilt (+10 XP)'),
                        onPressed: sideQuestQuota.canClaim
                            ? () => _completeQuest(
                                  context,
                                  ref,
                                  'Rest side quest complete!',
                                )
                            : null,
                      ),
                      ActionChip(
                        avatar: const Icon(Icons.ac_unit, size: 18),
                        label: const Text('Cool Down Break (+10 XP)'),
                        onPressed: sideQuestQuota.canClaim
                            ? () => _completeQuest(
                                  context,
                                  ref,
                                  'Cooling side quest complete!',
                                )
                            : null,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _completeQuest(
    BuildContext context,
    WidgetRef ref,
    String title,
  ) async {
    final result = await ref.read(databaseProvider).completeSideQuest();
    if (context.mounted) {
      final msg = result.grantedXp == 0 && result.grantedTreats == 0
          ? 'Daily Side Quest cap reached (30 XP & 3 treats)!'
          : '$title +${result.grantedXp} XP & +${result.grantedTreats} treat(s)';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(msg)),
      );
    }
  }
}

class _AchievementsSection extends ConsumerWidget {
  const _AchievementsSection({
    required this.level,
    required this.flareMode,
  });

  final int level;
  final bool flareMode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final checkInCount = ref.watch(
      recentCheckInsProvider.select((a) => a.value?.length ?? 0),
    );
    final medLogsTaken = ref.watch(
      recentMedicationLogsProvider.select(
        (a) => (a.value ?? const <MedicationLog>[])
            .where((l) => l.status == 'taken')
            .length,
      ),
    );
    final cogCount = ref.watch(
      symptomCognitiveTestsProvider.select((a) => a.value?.length ?? 0),
    );
    final exerciseCount = ref.watch(
      exerciseLogsProvider.select((a) => a.value?.length ?? 0),
    );
    final flareCount = ref.watch(
      flareLogsProvider.select((a) => a.value?.length ?? 0),
    );
    final careTeamCount = ref.watch(
      careTeamProvider.select((a) => a.value?.length ?? 0),
    );
    final docCount = ref.watch(
      vaultDocsProvider.select((a) => a.value?.length ?? 0),
    );
    final apptCount = ref.watch(
      appointmentsProvider.select((a) => a.value?.length ?? 0),
    );
    final hydrationMl = ref.watch(
      todayPacingProvider.select((a) => a.value?.hydrationMl ?? 0),
    );
    final hydrationGoalMl = ref.watch(
      profileStreamProvider.select((a) => a.value?.dailyHydrationGoalMl ?? 2000),
    );

    final achievements = CompanionLogic.evaluateAchievements(
      checkInCount: checkInCount,
      medLogsTaken: medLogsTaken,
      maxHydrationMl: hydrationMl,
      hydrationGoalMl: hydrationGoalMl,
      cognitiveTestCount: cogCount,
      exerciseCount: exerciseCount,
      flareCount: flareCount,
      flareCareActive: flareMode,
      vaultPreparedCount: careTeamCount + docCount + apptCount,
      companionLevel: level,
    );
    final unlockedCount = achievements.where((a) => a.unlocked).length;

    return _AchievementsCard(
      achievements: achievements,
      unlockedCount: unlockedCount,
    );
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
            SectionHeading(
              title: 'Achievements',
              icon: Icons.emoji_events_outlined,
              badgeColor: Theme.of(context).colorScheme.secondaryContainer,
              iconColor: Theme.of(context).colorScheme.onSecondaryContainer,
              trailing: MetricPill(
                label: '$unlockedCount / ${achievements.length}',
              ),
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
