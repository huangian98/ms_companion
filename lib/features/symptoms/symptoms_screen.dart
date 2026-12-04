import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/database/app_database.dart';
import '../../core/layout/foldable_layout.dart';
import '../../core/providers.dart';
import 'cognitive_test_logic.dart';
import 'fatigue_factors_logic.dart';

final recentCheckInsProvider = StreamProvider<List<SymptomCheckIn>>((ref) {
  return ref.watch(databaseProvider).watchRecentCheckIns(limit: 200);
});

final symptomCognitiveTestsProvider = StreamProvider<List<CognitiveTest>>((ref) {
  return ref.watch(databaseProvider).watchCognitiveTests(limit: 200);
});

final flareLogsProvider = StreamProvider<List<FlareLog>>((ref) {
  return ref.watch(databaseProvider).watchFlareLogs();
});

const List<String> commonMsTriggers = [
  'Heat',
  'Poor Sleep',
  'Stress',
  'Overexertion',
  'Illness',
  'Dehydration',
];

class SymptomsScreen extends ConsumerWidget {
  const SymptomsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final checkInsAsync = ref.watch(recentCheckInsProvider);
    final cogTestsAsync = ref.watch(symptomCognitiveTestsProvider);
    final flaresAsync = ref.watch(flareLogsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Symptoms & Wellbeing')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showQuickCheckInSheet(context, ref),
        icon: const Icon(Icons.bolt),
        label: const Text('1-Tap Check-In'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          checkInsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text('Error: $e'),
            data: (checkIns) {
              final cogTests = cogTestsAsync.value ?? [];
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _InteractiveTrendCardAlias(
                    checkIns: checkIns,
                    cognitiveTests: cogTests,
                  ),
                  const SizedBox(height: 16),
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.psychology_outlined),
                      title: const Text('Cognitive Function Check'),
                      subtitle: const Text(
                          '30s Symbol-Digit processing speed test & history'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => context.push('/cognitive'),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Flare / Relapse Log',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      TextButton.icon(
                        onPressed: () => showAddFlareDialog(context, ref),
                        icon: const Icon(Icons.warning_amber_rounded),
                        label: const Text('Log Flare'),
                      ),
                    ],
                  ),
                  flaresAsync.when(
                    loading: () => const SizedBox.shrink(),
                    error: (e, _) => Text('Error: $e'),
                    data: (flares) {
                      if (flares.isEmpty) {
                        return const Card(
                          child: Padding(
                            padding: EdgeInsets.all(16),
                            child: Text('No flares logged.'),
                          ),
                        );
                      }
                      return Column(
                        children: flares.map((f) {
                          final active = f.endDate == null;
                          return Card(
                            child: ListTile(
                              leading: Icon(
                                Icons.local_fire_department,
                                color: active ? Colors.red : Colors.grey,
                              ),
                              title: Text(f.symptoms),
                              subtitle: Text(
                                'Started ${DateFormat.MMMd().format(f.startDate)}'
                                '${f.endDate != null ? ' • Ended ${DateFormat.MMMd().format(f.endDate!)}' : ' • Ongoing'}'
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
                                    onPressed: () => ref
                                        .read(databaseProvider)
                                        .deleteFlareLog(f.id),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Recent Check-Ins',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  ...checkIns.take(10).map((c) {
                    return Card(
                      child: ListTile(
                        title: Text(DateFormat.MMMd().add_jm().format(c.date)),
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
                  const SizedBox(height: 80),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

/// Dialog for logging a new MS flare / relapse.
Future<void> showAddFlareDialog(BuildContext context, WidgetRef ref) async {
  final symptomsCtrl = TextEditingController();
  final notesCtrl = TextEditingController();
  int severity = 3;

  try {
    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('Log Flare / Relapse'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: symptomsCtrl,
                decoration: const InputDecoration(
                  labelText: 'Primary symptoms (e.g. optic neuritis, numbness)',
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Text('Severity: '),
                  Expanded(
                    child: Slider(
                      value: severity.toDouble(),
                      min: 1,
                      max: 5,
                      divisions: 4,
                      label: '$severity',
                      onChanged: (v) => setState(() => severity = v.round()),
                    ),
                  ),
                ],
              ),
              TextField(
                controller: notesCtrl,
                decoration: const InputDecoration(
                  labelText: 'Treatment / notes (optional)',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () async {
                if (symptomsCtrl.text.trim().isEmpty) return;
                final db = ref.read(databaseProvider);
                await db.addFlareLog(
                  FlareLogsCompanion.insert(
                    startDate: DateTime.now(),
                    symptoms: symptomsCtrl.text.trim(),
                    severity: Value(severity),
                    treatmentNotes: Value(notesCtrl.text.trim()),
                  ),
                );
                await db.awardCompanionCare(
                  xpDelta: 10,
                  treatsDelta: 1,
                  happinessDelta: 5,
                );
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Save Flare'),
            ),
          ],
        ),
      ),
    );
  } finally {
    symptomsCtrl.dispose();
    notesCtrl.dispose();
  }
}

/// Quick 1-tap check-in bottom sheet usable from Dashboard or SymptomsScreen.
Future<void> showQuickCheckInSheet(BuildContext context, WidgetRef ref) async {
  int fatigue = 2;
  int brainFog = 2;
  int spasticityPain = 2;
  int mobility = 2;
  int mood = 3;
  final selectedTriggers = <String>{};
  final selectedHelpers = <String>{};
  final selectedBarriers = <String>{};
  final notesCtrl = TextEditingController();

  try {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      constraints: kFoldableSheetConstraints,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Quick Daily Check-In',
                  style: Theme.of(ctx).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                _ScaleRow(
                  label: 'Fatigue (1=Low, 5=Severe)',
                  value: fatigue,
                  onChanged: (v) => setState(() => fatigue = v),
                ),
                _ScaleRow(
                  label: 'Brain Fog',
                  value: brainFog,
                  onChanged: (v) => setState(() => brainFog = v),
                ),
                _ScaleRow(
                  label: 'Spasticity / Pain',
                  value: spasticityPain,
                  onChanged: (v) => setState(() => spasticityPain = v),
                ),
                _ScaleRow(
                  label: 'Mobility Difficulty',
                  value: mobility,
                  onChanged: (v) => setState(() => mobility = v),
                ),
                _ScaleRow(
                  label: 'Mood (1=Low, 5=Great)',
                  value: mood,
                  onChanged: (v) => setState(() => mood = v),
                ),
                const SizedBox(height: 8),
                const Text('Triggers today:'),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  children: commonMsTriggers.map((t) {
                    final selected = selectedTriggers.contains(t);
                    return FilterChip(
                      label: Text(t),
                      selected: selected,
                      onSelected: (v) => setState(() {
                        if (v) {
                          selectedTriggers.add(t);
                        } else {
                          selectedTriggers.remove(t);
                        }
                      }),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 10),
                const Text('What helped your energy? (Helpers):'),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  children: FatigueFactorsLogic.fatigueHelpers.map((h) {
                    final selected = selectedHelpers.contains(h);
                    return FilterChip(
                      label: Text(h),
                      selected: selected,
                      onSelected: (v) => setState(() {
                        if (v) {
                          selectedHelpers.add(h);
                        } else {
                          selectedHelpers.remove(h);
                        }
                      }),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 10),
                const Text('What got in the way? (Barriers):'),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  children: FatigueFactorsLogic.fatigueBarriers.map((b) {
                    final selected = selectedBarriers.contains(b);
                    return FilterChip(
                      label: Text(b),
                      selected: selected,
                      onSelected: (v) => setState(() {
                        if (v) {
                          selectedBarriers.add(b);
                        } else {
                          selectedBarriers.remove(b);
                        }
                      }),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: notesCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Quick note (optional)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () async {
                      final db = ref.read(databaseProvider);
                      await db.addSymptomCheckIn(
                        SymptomCheckInsCompanion.insert(
                          date: DateTime.now(),
                          fatigue: Value(fatigue),
                          brainFog: Value(brainFog),
                          spasticityPain: Value(spasticityPain),
                          mobility: Value(mobility),
                          mood: Value(mood),
                          triggersJson:
                              Value(jsonEncode(selectedTriggers.toList())),
                          helpersJson:
                              Value(jsonEncode(selectedHelpers.toList())),
                          barriersJson:
                              Value(jsonEncode(selectedBarriers.toList())),
                          notes: Value(notesCtrl.text.trim()),
                        ),
                      );
                      await db.awardCompanionCare(
                        xpDelta: 15,
                        treatsDelta: 1,
                        happinessDelta: 5,
                      );
                      if (ctx.mounted) Navigator.pop(ctx);
                    },
                    child: const Text('Save Check-In'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  } finally {
    notesCtrl.dispose();
  }
}

class _ScaleRow extends StatelessWidget {
  const _ScaleRow({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 4),
          SegmentedButton<int>(
            segments: const [
              ButtonSegment(value: 1, label: Text('1')),
              ButtonSegment(value: 2, label: Text('2')),
              ButtonSegment(value: 3, label: Text('3')),
              ButtonSegment(value: 4, label: Text('4')),
              ButtonSegment(value: 5, label: Text('5')),
            ],
            selected: {value},
            onSelectionChanged: (s) => onChanged(s.first),
          ),
        ],
      ),
    );
  }
}

enum _TrendMetric {
  fatigue('Fatigue', Colors.teal),
  brainFog('Brain Fog', Colors.amber),
  pain('Pain', Colors.deepOrange),
  mobility('Mobility', Colors.indigo),
  mood('Mood', Colors.green),
  cognitive('Cognitive', Colors.purple);

  const _TrendMetric(this.label, this.color);
  final String label;
  final Color color;
}

typedef _InteractiveTrendCardAlias = InteractiveTrendCard;

class InteractiveTrendCard extends StatefulWidget {
  const InteractiveTrendCard({
    super.key,
    required this.checkIns,
    required this.cognitiveTests,
  });

  final List<SymptomCheckIn> checkIns;
  final List<CognitiveTest> cognitiveTests;

  @override
  State<InteractiveTrendCard> createState() => _InteractiveTrendCardState();
}

class _InteractiveTrendCardState extends State<InteractiveTrendCard> {
  int _selectedDays = 14;
  final Set<_TrendMetric> _selectedMetrics = {
    _TrendMetric.fatigue,
    _TrendMetric.brainFog,
  };

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final windowStart = now.subtract(Duration(days: _selectedDays));

    final filteredCheckIns = widget.checkIns
        .where((c) => !c.date.isBefore(windowStart))
        .toList()
      ..sort((a, b) => a.date.compareTo(b.date));

    final filteredCog = widget.cognitiveTests
        .where((t) => !t.completedAt.isBefore(windowStart))
        .toList()
      ..sort((a, b) => a.completedAt.compareTo(b.completedAt));

    final onlyCognitive = _selectedMetrics.length == 1 &&
        _selectedMetrics.contains(_TrendMetric.cognitive);
    final includesCognitive = _selectedMetrics.contains(_TrendMetric.cognitive);
    final baseline = CognitiveTestLogic.computeBaseline(widget.cognitiveTests);

    final orderedSeries = <_TrendMetric>[];
    final bars = <LineChartBarData>[];

    double xFor(DateTime dt) =>
        dt.difference(windowStart).inMinutes / (24.0 * 60.0);

    for (final metric in _TrendMetric.values) {
      if (!_selectedMetrics.contains(metric)) continue;

      final spots = <FlSpot>[];
      if (metric == _TrendMetric.cognitive) {
        for (final t in filteredCog) {
          final rawScore = CognitiveTestLogic.scoreForTest(t).toDouble();
          final y = onlyCognitive ? rawScore : 1.0 + (rawScore / 25.0);
          spots.add(FlSpot(xFor(t.completedAt), y));
        }
      } else {
        for (final c in filteredCheckIns) {
          final val = switch (metric) {
            _TrendMetric.fatigue => c.fatigue,
            _TrendMetric.brainFog => c.brainFog,
            _TrendMetric.pain => c.spasticityPain,
            _TrendMetric.mobility => c.mobility,
            _TrendMetric.mood => c.mood,
            _TrendMetric.cognitive => 0,
          };
          spots.add(FlSpot(xFor(c.date), val.toDouble()));
        }
      }

      if (spots.isNotEmpty) {
        orderedSeries.add(metric);
        bars.add(
          LineChartBarData(
            spots: spots,
            isCurved: spots.length > 2,
            color: metric.color,
            barWidth: 3,
            dotData: FlDotData(show: spots.length <= 20),
          ),
        );
      }
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Interactive Health & Cognitive Trends',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: SegmentedButton<int>(
                segments: const [
                  ButtonSegment(value: 7, label: Text('7D')),
                  ButtonSegment(value: 14, label: Text('14D')),
                  ButtonSegment(value: 30, label: Text('30D')),
                  ButtonSegment(value: 90, label: Text('90D')),
                ],
                selected: {_selectedDays},
                onSelectionChanged: (s) =>
                    setState(() => _selectedDays = s.first),
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 4,
              children: _TrendMetric.values.map((m) {
                final selected = _selectedMetrics.contains(m);
                return FilterChip(
                  label: Text(m.label),
                  selected: selected,
                  selectedColor: m.color.withValues(alpha: 0.2),
                  checkmarkColor: m.color,
                  onSelected: (on) {
                    setState(() {
                      if (on) {
                        _selectedMetrics.add(m);
                      } else if (_selectedMetrics.length > 1) {
                        _selectedMetrics.remove(m);
                      }
                    });
                  },
                );
              }).toList(),
            ),
            if (includesCognitive && !onlyCognitive) ...[
              const SizedBox(height: 6),
              Text(
                'Cognitive (0–100) is scaled to 1–5 here; tap any point for exact values.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
            const SizedBox(height: 12),
            SizedBox(
              height: 190,
              child: bars.isEmpty
                  ? Center(
                      child: Text(
                        'No entries in the last $_selectedDays days for the selected metrics.',
                        textAlign: TextAlign.center,
                      ),
                    )
                  : LineChart(
                      LineChartData(
                        minX: 0,
                        maxX: _selectedDays.toDouble(),
                        minY: onlyCognitive ? 0 : 1,
                        maxY: onlyCognitive ? 100 : 5,
                        titlesData: FlTitlesData(
                          topTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          rightTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 24,
                              interval: (_selectedDays / 3).clamp(1, 30),
                              getTitlesWidget: (val, meta) {
                                final dt = windowStart.add(
                                  Duration(hours: (val * 24).round()),
                                );
                                return Padding(
                                  padding: const EdgeInsets.only(top: 6),
                                  child: Text(
                                    DateFormat.Md().format(dt),
                                    style:
                                        Theme.of(context).textTheme.labelSmall,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        extraLinesData: ExtraLinesData(
                          horizontalLines: [
                            if (onlyCognitive && baseline != null)
                              HorizontalLine(
                                y: baseline.avgCognitiveScore,
                                color: Theme.of(context).colorScheme.secondary,
                                strokeWidth: 1.5,
                                dashArray: [6, 4],
                              ),
                          ],
                        ),
                        lineTouchData: LineTouchData(
                          touchTooltipData: LineTouchTooltipData(
                            getTooltipItems: (touchedSpots) {
                              return touchedSpots.map((spot) {
                                final metric = orderedSeries[spot.barIndex];
                                final dt = windowStart.add(
                                  Duration(hours: (spot.x * 24).round()),
                                );
                                final valueText =
                                    metric == _TrendMetric.cognitive
                                        ? (onlyCognitive
                                            ? '${spot.y.round()}/100'
                                            : '${((spot.y - 1.0) * 25.0).round()}/100')
                                        : '${spot.y.toStringAsFixed(0)}/5';
                                return LineTooltipItem(
                                  '${metric.label} (${DateFormat.MMMd().format(dt)}): $valueText',
                                  TextStyle(
                                    color: metric.color,
                                    fontWeight: FontWeight.w600,
                                  ),
                                );
                              }).toList();
                            },
                          ),
                        ),
                        lineBarsData: bars,
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
