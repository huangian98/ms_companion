import 'dart:async';
import 'dart:math';

import 'package:drift/drift.dart' show Value;
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/database/app_database.dart';
import '../../core/layout/foldable_layout.dart';
import '../../core/providers.dart';
import 'cognitive_test_logic.dart';

final cognitiveTestsProvider = StreamProvider<List<CognitiveTest>>((ref) {
  return ref.watch(databaseProvider).watchCognitiveTests(limit: 30);
});

class CognitiveTestScreen extends ConsumerStatefulWidget {
  const CognitiveTestScreen({super.key});

  @override
  ConsumerState<CognitiveTestScreen> createState() =>
      _CognitiveTestScreenState();
}

class _CognitiveTestScreenState extends ConsumerState<CognitiveTestScreen> {
  static const int _sessionDurationSeconds = 30;

  final _rng = Random();
  final _notesCtrl = TextEditingController();
  Timer? _timer;
  final Stopwatch _itemStopwatch = Stopwatch();

  bool _running = false;
  bool _finished = false;
  int _secondsLeft = _sessionDurationSeconds;
  List<SymbolDigitPair> _key = CognitiveTestLogic.generateSymbolKey();
  late SymbolDigitPair _target;
  int _score = 0;
  int _attempts = 0;
  final List<int> _reactionTimesMs = [];
  final List<int> _pdqAnswers = List<int>.filled(5, 1);
  bool _includePdq = true;
  bool _markAsBaseline = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _target = _key.first;
  }

  @override
  void dispose() {
    _timer?.cancel();
    _itemStopwatch.stop();
    _notesCtrl.dispose();
    super.dispose();
  }

  void _startTest({required bool hasExistingBaseline}) {
    _timer?.cancel();
    setState(() {
      _key = CognitiveTestLogic.generateSymbolKey(
        random: _rng,
        previousKey: _key,
      );
      _target = _key[_rng.nextInt(_key.length)];
      _score = 0;
      _attempts = 0;
      _reactionTimesMs.clear();
      _notesCtrl.clear();
      for (var i = 0; i < _pdqAnswers.length; i++) {
        _pdqAnswers[i] = 1;
      }
      _markAsBaseline = !hasExistingBaseline;
      _secondsLeft = _sessionDurationSeconds;
      _running = true;
      _finished = false;
    });
    _itemStopwatch
      ..reset()
      ..start();

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() {
        if (_secondsLeft > 1) {
          _secondsLeft--;
        } else {
          _finishTest();
        }
      });
    });
  }

  void _onDigitTap(int digit) {
    if (!_running) return;
    final elapsedMs = _itemStopwatch.elapsedMilliseconds;
    _itemStopwatch
      ..reset()
      ..start();

    setState(() {
      _attempts++;
      if (digit == _target.digit) {
        _score++;
      }
      _reactionTimesMs.add(elapsedMs);
      _target = _key[_rng.nextInt(_key.length)];
    });
  }

  void _finishTest() {
    _timer?.cancel();
    _itemStopwatch.stop();
    setState(() {
      _running = false;
      _finished = true;
    });
  }

  Future<void> _saveResult() async {
    setState(() => _saving = true);
    try {
      final elapsedSeconds = (_sessionDurationSeconds - _secondsLeft)
          .clamp(1, _sessionDurationSeconds);
      final avgMs = CognitiveTestLogic.calculateAvgReactionMs(_reactionTimesMs);
      final pdqTotal = _includePdq
          ? _pdqAnswers.reduce((a, b) => a + b)
          : null;

      final db = ref.read(databaseProvider);
      await db.addCognitiveTest(
        CognitiveTestsCompanion.insert(
          completedAt: DateTime.now(),
          testType: const Value('symbol_match'),
          score: _score,
          totalAttempts: _attempts,
          durationSeconds: elapsedSeconds,
          avgReactionMs: Value(avgMs),
          pdqScore: Value(pdqTotal),
          isBaseline: Value(_markAsBaseline),
          notes: Value(_notesCtrl.text.trim()),
        ),
      );
      await db.awardCompanionCare(
        xpDelta: 15,
        treatsDelta: 1,
        happinessDelta: 5,
      );
      if (mounted) {
        setState(() {
          _finished = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Cognitive check saved.')),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final historyAsync = ref.watch(cognitiveTestsProvider);
    final tests = historyAsync.value ?? [];
    final baseline = CognitiveTestLogic.computeBaseline(tests);
    final hasExplicitBaseline = tests.any((t) => t.isBaseline);

    return Scaffold(
      appBar: AppBar(title: const Text('Cognitive Function & Brain Fog')),
      body: AdaptiveContentContainer(
        child: ListView(
          padding: const EdgeInsets.all(16),
        children: [
          if (baseline != null) ...[
            Card(
              color: Theme.of(context)
                  .colorScheme
                  .primaryContainer
                  .withValues(alpha: 0.45),
              child: ListTile(
                leading: const Icon(Icons.track_changes),
                title: Text(
                  'Baseline Cognitive Score: ${baseline.avgCognitiveScore.round()} / 100',
                ),
                subtitle: Text(
                  'SDMT avg: ${baseline.avgScore.toStringAsFixed(1)} correct (${baseline.avgReactionMs.round()} ms)'
                  ' • ${hasExplicitBaseline ? '${baseline.count} marked baseline check(s)' : 'Initial check used as baseline'}',
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
          if (tests.isNotEmpty) ...[
            Text(
              'Cognitive Score Over Time (0–100)',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 170,
              child: tests.length < 2
                  ? Card(
                      child: Center(
                        child: Text(
                          'Latest Cognitive Score: ${CognitiveTestLogic.scoreForTest(tests.first)} / 100\nComplete 1 more check to plot your trend.',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    )
                  : _CognitiveScoreTrendChart(
                      tests: tests,
                      baselineScore: baseline?.avgCognitiveScore,
                    ),
            ),
            const SizedBox(height: 12),
          ],
          if (!_running && !_finished) ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Research-Based Brain Fog Baseline Check',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Combines two validated MS cognitive measures:\n'
                      '1. SDMT-inspired 30s Symbol-Digit Processing Speed task (BICAMS).\n'
                      '2. PDQ-5 Perceived Deficits Questionnaire (MSQLI) for subjective brain fog.\n\n'
                      'Results are compared against your personal baseline to help spot brain fog changes.',
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: () => _startTest(
                          hasExistingBaseline: hasExplicitBaseline,
                        ),
                        icon: const Icon(Icons.play_arrow),
                        label: Text(
                          hasExplicitBaseline
                              ? 'Start 30s Cognitive Check'
                              : 'Establish Personal Baseline',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ] else if (_running) ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Time: ${_secondsLeft}s',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          'Score: $_score / $_attempts',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 10,
                      runSpacing: 8,
                      alignment: WrapAlignment.center,
                      children: _key
                          .map(
                            (pair) => Chip(
                              label: Text(
                                '${pair.symbol} = ${pair.digit}',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      _target.symbol,
                      style: const TextStyle(fontSize: 64),
                    ),
                    const SizedBox(height: 24),
                    GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 3,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 1.5,
                      children: [
                        for (var d = 1; d <= 6; d++)
                          FilledButton.tonal(
                            onPressed: () => _onDigitTap(d),
                            child: Text(
                              '$d',
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {
                            _timer?.cancel();
                            _itemStopwatch.stop();
                            setState(() => _running = false);
                          },
                          child: const Text('Cancel'),
                        ),
                        const SizedBox(width: 8),
                        OutlinedButton(
                          onPressed: _finishTest,
                          child: const Text('Finish Early'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ] else if (_finished) ...[
            Builder(
              builder: (context) {
                final avgMs = CognitiveTestLogic.calculateAvgReactionMs(
                    _reactionTimesMs);
                final elapsedSeconds = (_sessionDurationSeconds - _secondsLeft)
                    .clamp(1, _sessionDurationSeconds);
                final pdqTotal = _includePdq
                    ? _pdqAnswers.reduce((a, b) => a + b)
                    : null;
                final cogScore = CognitiveTestLogic.calculateCognitiveScore(
                  score: _score,
                  totalAttempts: _attempts,
                  durationSeconds: elapsedSeconds,
                  pdqScore: pdqTotal,
                );
                final delta = (!_markAsBaseline && baseline != null)
                    ? cogScore - baseline.avgCognitiveScore.round()
                    : null;
                final deltaText = delta == null
                    ? ''
                    : ' (${delta >= 0 ? '+$delta' : '$delta'} vs baseline)';
                final assessment = CognitiveTestLogic.assessBrainFog(
                  score: _score,
                  avgReactionMs: avgMs,
                  pdqScore: pdqTotal,
                  baseline: _markAsBaseline ? null : baseline,
                );
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Cognitive Score: $cogScore / 100$deltaText',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${assessment.label} • ${assessment.detail}',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'SDMT: $_score / $_attempts correct '
                          '(${CognitiveTestLogic.calculateAccuracyPercent(_score, _attempts).toStringAsFixed(0)}%) • $avgMs ms avg',
                        ),
                        const Divider(height: 24),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('Include PDQ-5 Brain Fog Questions'),
                          subtitle: const Text(
                              '5 validated MS perceived-deficits items (0-20)'),
                          value: _includePdq,
                          onChanged: (v) => setState(() => _includePdq = v),
                        ),
                        if (_includePdq) ...[
                          for (var i = 0;
                              i < CognitiveTestLogic.pdq5Questions.length;
                              i++)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${i + 1}. ${CognitiveTestLogic.pdq5Questions[i].prompt}',
                                    style:
                                        Theme.of(context).textTheme.bodyMedium,
                                  ),
                                  const SizedBox(height: 4),
                                  SegmentedButton<int>(
                                    segments: const [
                                      ButtonSegment(value: 0, label: Text('0')),
                                      ButtonSegment(value: 1, label: Text('1')),
                                      ButtonSegment(value: 2, label: Text('2')),
                                      ButtonSegment(value: 3, label: Text('3')),
                                      ButtonSegment(value: 4, label: Text('4')),
                                    ],
                                    selected: {_pdqAnswers[i]},
                                    onSelectionChanged: (s) => setState(
                                        () => _pdqAnswers[i] = s.first),
                                  ),
                                ],
                              ),
                            ),
                          Text(
                            'Scale: 0 = Never, 4 = Almost Always (Total: ${_pdqAnswers.reduce((a, b) => a + b)}/20)',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          const SizedBox(height: 8),
                        ],
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('Mark as Personal Baseline'),
                          subtitle: const Text(
                              'Best done on a rested, low-symptom day'),
                          value: _markAsBaseline,
                          onChanged: (v) => setState(() => _markAsBaseline = v),
                        ),
                        TextField(
                          controller: _notesCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Notes (e.g. rested, warm day, brain fog)',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            TextButton(
                              onPressed: _saving
                                  ? null
                                  : () => setState(() => _finished = false),
                              child: const Text('Discard'),
                            ),
                            const Spacer(),
                            FilledButton(
                              onPressed: _saving ? null : _saveResult,
                              child: Text(_saving ? 'Saving...' : 'Save Result'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
          const SizedBox(height: 24),
          Text(
            'Recorded Cognitive Checks',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          historyAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text('Error: $e'),
            data: (items) {
              if (items.isEmpty) {
                return const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text('No cognitive checks recorded yet.'),
                  ),
                );
              }
              return Column(
                children: items.map((t) {
                  final acc = CognitiveTestLogic.calculateAccuracyPercent(
                    t.score,
                    t.totalAttempts,
                  );
                  final cogScore = CognitiveTestLogic.scoreForTest(t);
                  final delta = (!t.isBaseline && baseline != null)
                      ? cogScore - baseline.avgCognitiveScore.round()
                      : null;
                  final deltaText = delta == null
                      ? ''
                      : ' (${delta >= 0 ? '+$delta' : '$delta'})';
                  final fog = CognitiveTestLogic.assessBrainFog(
                    score: t.score,
                    avgReactionMs: t.avgReactionMs,
                    pdqScore: t.pdqScore,
                    baseline: t.isBaseline ? null : baseline,
                  );
                  return Card(
                    child: ListTile(
                      leading: Icon(
                        t.isBaseline ? Icons.star : Icons.psychology_outlined,
                        color: t.isBaseline
                            ? Theme.of(context).colorScheme.secondary
                            : null,
                      ),
                      title: Text(
                        'Score: $cogScore/100$deltaText • ${t.isBaseline ? 'Baseline' : fog.label}',
                      ),
                      subtitle: Text(
                        '${DateFormat.MMMd().add_jm().format(t.completedAt)}'
                        ' • SDMT ${t.score}/${t.totalAttempts} (${acc.toStringAsFixed(0)}%)'
                        ' • ${t.avgReactionMs} ms'
                        '${t.pdqScore != null ? ' • PDQ-5: ${t.pdqScore}/20' : ''}'
                        '${t.notes.isNotEmpty ? ' • ${t.notes}' : ''}',
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            tooltip: t.isBaseline
                                ? 'Unmark baseline'
                                : 'Set as baseline',
                            icon: Icon(
                              t.isBaseline ? Icons.star : Icons.star_border,
                            ),
                            onPressed: () => ref
                                .read(databaseProvider)
                                .setCognitiveBaseline(t.id, !t.isBaseline),
                          ),
                          IconButton(
                            tooltip: 'Delete cognitive check',
                            icon: const Icon(Icons.delete_outline),
                            onPressed: () => ref
                                .read(databaseProvider)
                                .deleteCognitiveTest(t.id),
                          ),
                        ],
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

class _CognitiveScoreTrendChart extends StatelessWidget {
  const _CognitiveScoreTrendChart({
    required this.tests,
    required this.baselineScore,
  });

  final List<CognitiveTest> tests;
  final double? baselineScore;

  @override
  Widget build(BuildContext context) {
    final ordered = tests.take(14).toList().reversed.toList();
    final spots = <FlSpot>[
      for (var i = 0; i < ordered.length; i++)
        FlSpot(i.toDouble(), CognitiveTestLogic.scoreForTest(ordered[i]).toDouble()),
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: LineChart(
          LineChartData(
            minY: 0,
            maxY: 100,
            titlesData: const FlTitlesData(
              topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
              rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
              bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            ),
            extraLinesData: ExtraLinesData(
              horizontalLines: [
                if (baselineScore != null)
                  HorizontalLine(
                    y: baselineScore!,
                    color: Theme.of(context).colorScheme.secondary,
                    strokeWidth: 1.5,
                    dashArray: [6, 4],
                  ),
              ],
            ),
            lineBarsData: [
              LineChartBarData(
                spots: spots,
                isCurved: true,
                color: Theme.of(context).colorScheme.primary,
                barWidth: 3,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
