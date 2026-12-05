import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/database/app_database.dart';
import '../../core/layout/foldable_layout.dart';
import '../../core/providers.dart';
import '../../core/theme/ui_components.dart';
import 'mood_screener_logic.dart';

final moodScreeningsProvider = StreamProvider<List<MoodScreening>>((ref) {
  return ref.watch(databaseProvider).watchMoodScreenings(limit: 30);
});

/// Ultra-brief PHQ-2 (depression) + GAD-2 (anxiety) self-screening screen.
class MoodScreenerScreen extends ConsumerStatefulWidget {
  const MoodScreenerScreen({super.key});

  @override
  ConsumerState<MoodScreenerScreen> createState() => _MoodScreenerScreenState();
}

class _MoodScreenerScreenState extends ConsumerState<MoodScreenerScreen> {
  final List<int> _answers =
      List<int>.filled(MoodScreenerLogic.questions.length, 0);
  final _notesCtrl = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _saveScreening() async {
    if (_saving) return;
    setState(() => _saving = true);
    try {
      final result = MoodScreenerLogic.evaluate(_answers);
      final db = ref.read(databaseProvider);
      await db.addMoodScreening(
        MoodScreeningsCompanion.insert(
          completedAt: DateTime.now(),
          phq2Score: result.phq2Score,
          gad2Score: result.gad2Score,
          totalScore: result.totalScore,
          notes: Value(_notesCtrl.text.trim()),
        ),
      );
      await db.awardCompanionCare(
        xpDelta: 10,
        treatsDelta: 1,
        happinessDelta: 5,
      );
      _notesCtrl.clear();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Saved Mood Check (PHQ-2 ${result.phq2Score}/6 • GAD-2 ${result.gad2Score}/6 • ${result.severityLabel})',
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final historyAsync = ref.watch(moodScreeningsProvider);
    final preview = MoodScreenerLogic.evaluate(_answers);
    final elevated = preview.phq2Elevated || preview.gad2Elevated;

    return Scaffold(
      appBar: AppBar(title: const Text('Mood & Anxiety Check')),
      body: AdaptiveContentContainer(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              color: scheme.tertiaryContainer.withValues(alpha: 0.35),
              child: const Padding(
                padding: EdgeInsets.all(14),
                child: Text(
                  'Self-tracking tool (PHQ-2 + GAD-2), not a medical diagnosis. Results stay encrypted on your device and can be included in your Neurologist Visit Prep PDF.',
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SectionHeading(
                      title: 'Over the last 2 weeks, how often were you bothered by...',
                      icon: Icons.favorite_outline,
                      badgeColor: scheme.tertiaryContainer,
                      iconColor: scheme.onTertiaryContainer,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      MoodScreenerLogic.scaleLabels.join('  •  '),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                    ),
                    const SizedBox(height: 14),
                    for (var i = 0;
                        i < MoodScreenerLogic.questions.length;
                        i++)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${i + 1}. ${MoodScreenerLogic.questions[i].prompt}',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 6),
                            SegmentedButton<int>(
                              segments: const [
                                ButtonSegment(value: 0, label: Text('0')),
                                ButtonSegment(value: 1, label: Text('1')),
                                ButtonSegment(value: 2, label: Text('2')),
                                ButtonSegment(value: 3, label: Text('3')),
                              ],
                              selected: {_answers[i]},
                              onSelectionChanged: (s) =>
                                  setState(() => _answers[i] = s.first),
                            ),
                          ],
                        ),
                      ),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: elevated
                            ? scheme.secondaryContainer.withValues(alpha: 0.45)
                            : scheme.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              MetricPill(
                                label: preview.severityLabel,
                                backgroundColor: elevated
                                    ? scheme.secondaryContainer
                                    : scheme.primaryContainer,
                                foregroundColor: elevated
                                    ? scheme.onSecondaryContainer
                                    : scheme.onPrimaryContainer,
                              ),
                              Text(
                                'PHQ-2: ${preview.phq2Score}/6 • GAD-2: ${preview.gad2Score}/6 • Total: ${preview.totalScore}/12',
                                style: Theme.of(context)
                                    .textTheme
                                    .labelLarge,
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            preview.guidanceSummary,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          if (elevated) ...[
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                FilledButton.tonalIcon(
                                  onPressed: () => context.push('/resources'),
                                  icon: const Icon(Icons.support_outlined),
                                  label: const Text('MS Helplines & Resources'),
                                ),
                                OutlinedButton.icon(
                                  onPressed: () => context.go('/exercise'),
                                  icon: const Icon(Icons.self_improvement),
                                  label: const Text('Mindful Relief (MBCT)'),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _notesCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Notes for your clinic visit (optional)',
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: _saving ? null : _saveScreening,
                        icon: const Icon(Icons.check_circle_outline),
                        label: Text(
                          _saving
                              ? 'Saving...'
                              : 'Save Mood & Anxiety Check (+10 XP & +1 Treat)',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const SectionHeading(
              title: 'Past Mood & Anxiety Checks',
              icon: Icons.history,
            ),
            const SizedBox(height: 8),
            historyAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Text('Error: $e'),
              data: (rows) {
                if (rows.isEmpty) {
                  return const Card(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Text('No mood & anxiety checks recorded yet.'),
                    ),
                  );
                }
                return Column(
                  children: rows.map((row) {
                    final eval = MoodScreenerLogic.evaluateTotals(
                      phq2Score: row.phq2Score,
                      gad2Score: row.gad2Score,
                    );
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Card(
                        child: ListTile(
                          title: Text(
                            'PHQ-2 ${row.phq2Score}/6 • GAD-2 ${row.gad2Score}/6 (${eval.severityLabel})',
                          ),
                          subtitle: Text(
                            '${DateFormat.yMMMd().add_jm().format(row.completedAt)}'
                            '${row.notes.isNotEmpty ? ' — ${row.notes}' : ''}',
                          ),
                          trailing: IconButton(
                            tooltip: 'Delete entry',
                            icon: const Icon(Icons.delete_outline),
                            onPressed: () => ref
                                .read(databaseProvider)
                                .deleteMoodScreening(row.id),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
