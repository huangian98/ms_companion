import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/database/app_database.dart';
import '../../core/format/app_date_formats.dart';
import '../../core/layout/foldable_layout.dart';
import '../../core/providers.dart';
import '../../core/theme/ui_components.dart';
import '../heat/heat_banner.dart';
import '../medications/medications_screen.dart';
import '../pacing/pacing_widget.dart';
import '../symptoms/circadian_fatigue_logic.dart';
import '../symptoms/fatigue_factors_logic.dart';
import '../symptoms/morning_checkin_logic.dart';
import '../symptoms/morning_checkin_screen.dart';
import '../symptoms/symptoms_screen.dart';
import '../vault/vault_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MS Companion'),
        actions: const [_DashboardAppBarActions()],
      ),
      body: const FoldableTwoPane(
        startFlex: 5,
        endFlex: 6,
        startChildren: [
          _DashboardDateRow(),
          HeatBanner(),
          SizedBox(height: 12),
          _MorningCheckInSection(),
          SizedBox(height: 12),
          _QuickCheckInButton(),
          SizedBox(height: 12),
          PacingCard(),
        ],
        endChildren: [
          _DashboardTrendsAndInsights(),
          SizedBox(height: 12),
          _DashboardFeatureShortcuts(),
          SizedBox(height: 12),
          _ActiveMedsSummaryCard(),
          SizedBox(height: 20),
          _DashboardFlaresSection(),
          SizedBox(height: 20),
          _DashboardRecentCheckInsSection(),
          SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _DashboardAppBarActions extends ConsumerWidget {
  const _DashboardAppBarActions();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lowSpoon = ref.watch(lowSpoonModeProvider);
    final profile = ref.watch(profileStreamProvider).value;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          tooltip: lowSpoon ? 'Exit Low-Spoon Mode' : 'Low-Spoon / Flare Mode',
          onPressed: () => ref.read(lowSpoonModeProvider.notifier).toggle(),
          icon: Icon(lowSpoon ? Icons.visibility : Icons.contrast),
        ),
        IconButton(
          tooltip: 'Emergency Medical Card',
          onPressed: () => showEmergencyCardDialog(context, profile),
          icon: const Icon(Icons.medical_information_outlined),
        ),
        IconButton(
          tooltip: 'Reports & Security',
          onPressed: () => context.push('/reports'),
          icon: const Icon(Icons.settings_outlined),
        ),
      ],
    );
  }
}

class _DashboardDateRow extends ConsumerWidget {
  const _DashboardDateRow();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lowSpoon = ref.watch(lowSpoonModeProvider);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              AppDateFormats.yMMMEd.format(ref.watch(localDayProvider)),
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ),
          if (lowSpoon)
            const MetricPill(
              label: 'Low-Spoon Mode',
              icon: Icons.nightlight_round,
            ),
        ],
      ),
    );
  }
}

class _MorningCheckInSection extends ConsumerWidget {
  const _MorningCheckInSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todayMorning = ref.watch(todayMorningCheckInProvider).value;
    return _MorningCheckInTodayCard(todayMorning: todayMorning);
  }
}

class _QuickCheckInButton extends ConsumerWidget {
  const _QuickCheckInButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: () => showQuickCheckInSheet(context, ref),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.bolt),
            SizedBox(width: 8),
            Flexible(
              child: Text(
                '1-Tap Symptom & Wellbeing Check-In',
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardTrendsAndInsights extends ConsumerWidget {
  const _DashboardTrendsAndInsights();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final checkIns = ref.watch(recentCheckInsProvider).value ?? [];
    final cogTests = ref.watch(symptomCognitiveTestsProvider).value ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InteractiveTrendCard(
          checkIns: checkIns,
          cognitiveTests: cogTests,
        ),
        const SizedBox(height: 12),
        _CircadianFatigueCard(checkIns: checkIns),
        const SizedBox(height: 12),
        _FatigueHelpersBarriersCard(checkIns: checkIns),
      ],
    );
  }
}

class _DashboardFeatureShortcuts extends StatelessWidget {
  const _DashboardFeatureShortcuts();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      children: [
        Card(
          child: ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            leading: IconBadge(
              icon: Icons.psychology_outlined,
              backgroundColor: scheme.tertiaryContainer,
              iconColor: scheme.onTertiaryContainer,
            ),
            title: const Text('Cognitive Function Check'),
            subtitle: const Text(
                '30s Symbol-Digit processing speed test & history'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/cognitive'),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            leading: IconBadge(
              icon: Icons.battery_charging_full,
              backgroundColor: scheme.secondaryContainer,
              iconColor: scheme.onSecondaryContainer,
            ),
            title: const Text('Fatigue Impact Check (MFIS-5)'),
            subtitle: const Text(
                'Validated 5-item physical, cognitive & social fatigue scale'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/mfis'),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            leading: IconBadge(
              icon: Icons.favorite_outline,
              backgroundColor: scheme.tertiaryContainer,
              iconColor: scheme.onTertiaryContainer,
            ),
            title: const Text('Mood & Anxiety Check (PHQ-2 / GAD-2)'),
            subtitle: const Text(
                'Brief 4-item invisible mood & anxiety screener for clinic prep'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/mood'),
          ),
        ),
      ],
    );
  }
}

class _ActiveMedsSummaryCard extends ConsumerWidget {
  const _ActiveMedsSummaryCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final medsCount = ref.watch(
      activeMedicationsProvider.select((a) => a.value?.length ?? 0),
    );
    return Card(
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        leading: const IconBadge(icon: Icons.medication_outlined),
        title: const Text('Active Medications'),
        subtitle: Text(
          medsCount == 0
              ? 'Tap to add your DMT or daily medications'
              : '$medsCount active medication(s)',
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.go('/meds'),
      ),
    );
  }
}

class _DashboardFlaresSection extends ConsumerWidget {
  const _DashboardFlaresSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final flares = ref.watch(flareLogsProvider).value ?? [];
    final scheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeading(
          title: 'Flare / Relapse Log',
          icon: Icons.local_fire_department_outlined,
          badgeColor: scheme.errorContainer,
          iconColor: scheme.onErrorContainer,
          trailing: TextButton.icon(
            onPressed: () => showAddFlareDialog(context, ref),
            icon: const Icon(Icons.warning_amber_rounded),
            label: const Text('Log Flare'),
          ),
        ),
        const SizedBox(height: 8),
        if (flares.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text('No flares logged.'),
            ),
          )
        else
          ...flares.map((f) {
            final active = f.endDate == null;
            return Card(
              child: ListTile(
                leading: Icon(
                  Icons.local_fire_department,
                  color: active ? Colors.red : Colors.grey,
                ),
                title: Text(f.symptoms),
                subtitle: Text(
                  'Started ${AppDateFormats.mMMd.format(f.startDate)}'
                  '${f.endDate != null ? ' • Ended ${AppDateFormats.mMMd.format(f.endDate!)}' : ' • Ongoing'}'
                  ' • Severity ${f.severity}/5',
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (active)
                      TextButton(
                        onPressed: () => ref
                            .read(databaseProvider)
                            .resolveFlare(f.id, DateTime.now()),
                        child: const Text('Resolve'),
                      ),
                    IconButton(
                      tooltip: 'Delete flare entry',
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () =>
                          ref.read(databaseProvider).deleteFlareLog(f.id),
                    ),
                  ],
                ),
              ),
            );
          }),
      ],
    );
  }
}

class _DashboardRecentCheckInsSection extends ConsumerWidget {
  const _DashboardRecentCheckInsSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final checkIns = ref.watch(recentCheckInsProvider).value ?? [];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHeading(
          title: 'Recent Check-Ins',
          icon: Icons.history,
        ),
        const SizedBox(height: 8),
        if (checkIns.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text('No symptom check-ins logged yet.'),
            ),
          )
        else
          ...checkIns.take(10).map((c) {
            return Card(
              child: ListTile(
                title: Text(AppDateFormats.mMMdJm.format(c.date)),
                subtitle: Text(
                  'Fatigue: ${c.fatigue}/5 • Fog: ${c.brainFog}/5 • Pain: ${c.spasticityPain}/5 • Mood: ${c.mood}/5',
                ),
                trailing: IconButton(
                  tooltip: 'Delete check-in',
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => ref
                      .read(databaseProvider)
                      .deleteSymptomCheckIn(c.id),
                ),
              ),
            );
          }),
      ],
    );
  }
}

class _CircadianFatigueCard extends StatelessWidget {
  const _CircadianFatigueCard({required this.checkIns});

  final List<SymptomCheckIn> checkIns;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final summary = CircadianFatigueLogic.summarize(checkIns);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeading(
              title: 'Time-of-Day Fatigue Pattern',
              icon: Icons.schedule_outlined,
              trailing: summary.afternoonDipDetected
                  ? MetricPill(
                      label: 'Afternoon Dip',
                      backgroundColor: scheme.secondaryContainer,
                      foregroundColor: scheme.onSecondaryContainer,
                    )
                  : null,
            ),
            const SizedBox(height: 10),
            for (final bucket in summary.buckets)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            '${bucket.window.label} (${bucket.window.timeRange})',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                        Text(
                          bucket.count == 0
                              ? 'No logs'
                              : '${bucket.avgFatigue.toStringAsFixed(1)}/5 (${bucket.count}x)',
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    LinearProgressIndicator(
                      value: bucket.count > 0
                          ? (bucket.avgFatigue / 5.0).clamp(0.0, 1.0)
                          : 0.0,
                      color: bucket.window == CircadianWindow.afternoon &&
                              summary.afternoonDipDetected
                          ? scheme.secondary
                          : scheme.primary,
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 4),
            Text(
              summary.insight,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FatigueHelpersBarriersCard extends StatelessWidget {
  const _FatigueHelpersBarriersCard({required this.checkIns});

  final List<SymptomCheckIn> checkIns;

  @override
  Widget build(BuildContext context) {
    final summary = FatigueFactorsLogic.summarizeCheckIns(checkIns);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeading(
              title: 'Your Fatigue Helpers & Barriers',
              icon: Icons.insights_outlined,
            ),
            const SizedBox(height: 6),
            if (summary.topHelpers.isEmpty && summary.topBarriers.isEmpty)
              const Text(
                'Tag what helped your energy or got in the way during a 1-Tap Check-In to spot patterns for clinic visits.',
              )
            else ...[
              if (summary.topHelpers.isNotEmpty) ...[
                Text(
                  'Top Helpers',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: summary.topHelpers.take(4).map((e) {
                    return Chip(
                      avatar: const Icon(Icons.thumb_up_outlined, size: 16),
                      label: Text('${e.key} (${e.value})'),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 10),
              ],
              if (summary.topBarriers.isNotEmpty) ...[
                Text(
                  'Top Barriers',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: summary.topBarriers.take(4).map((e) {
                    return Chip(
                      avatar:
                          const Icon(Icons.warning_amber_outlined, size: 16),
                      label: Text('${e.key} (${e.value})'),
                    );
                  }).toList(),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}

class _MorningCheckInTodayCard extends StatelessWidget {
  const _MorningCheckInTodayCard({required this.todayMorning});

  final MorningCheckIn? todayMorning;

  @override
  Widget build(BuildContext context) {
    final entry = todayMorning;
    if (entry == null) {
      return Card(
        child: ListTile(
          leading: const Icon(Icons.wb_twilight),
          title: const Text('Morning Check-In'),
          subtitle: const Text(
            'Log sleep time & quality, morning energy, readiness & optional to-dos',
          ),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.push('/morning'),
        ),
      );
    }

    final sleep = MorningCheckInLogic.calculateSleepMetrics(
      bedtimeMinutes: entry.bedtimeMinutes,
      wakeTimeMinutes: entry.wakeTimeMinutes,
      sleepOnsetMinutes: entry.sleepOnsetMinutes,
      wasoMinutes: entry.wasoMinutes,
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.wb_twilight),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Today’s Morning Check-In',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                const SizedBox(width: 8),
                TextButton.icon(
                  onPressed: () => context.push('/morning'),
                  icon: const Icon(Icons.edit_outlined, size: 18),
                  label: const Text('Edit'),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Sleep ${MorningCheckInLogic.formatDuration(sleep.totalSleepMinutes)} '
              '(${sleep.sleepEfficiencyPercent}%) • '
              'Quality ${entry.sleepQuality}/5 • '
              'Energy ${entry.energyLevel}/5 • '
              'Readiness ${entry.readinessLevel}/5',
            ),
          ],
        ),
      ),
    );
  }
}
