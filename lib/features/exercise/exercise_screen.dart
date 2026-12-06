import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/app_database.dart';
import '../../core/format/app_date_formats.dart';
import '../../core/layout/foldable_layout.dart';
import '../../core/providers.dart';
import '../../core/theme/ui_components.dart';
import '../heat/heat_banner.dart';
import 'exercise_catalog.dart';

final exerciseLogsProvider = StreamProvider<List<ExerciseLog>>((ref) {
  return ref.watch(databaseProvider).watchExerciseLogs(limit: 50);
});

class ExerciseScreen extends ConsumerWidget {
  const ExerciseScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lowSpoon = ref.watch(lowSpoonModeProvider);
    final heatWarning = ref.watch(currentHeatProvider).value?.isWarning ?? false;
    final logsAsync = ref.watch(exerciseLogsProvider);

    final routines = ExerciseLogic.prioritizedRoutines(
      heatWarning: heatWarning,
      lowSpoon: lowSpoon,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('MS Exercise & Mobility')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showManualLogDialog(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Log Workout'),
      ),
      body: logsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error loading exercise logs: $e')),
        data: (logs) {
          final weeklyMinutes = ExerciseLogic.weeklyActiveMinutes(logs);
          final mindfulnessList = ExerciseLogic.mindfulnessRoutines(routines);
          final movementList = ExerciseLogic.movementRoutines(routines);
          final scheme = Theme.of(context).colorScheme;
          return FoldableTwoPane(
            startFlex: 6,
            endFlex: 5,
            startChildren: [
              if (heatWarning || lowSpoon) ...[
                Card(
                  color: scheme.tertiaryContainer,
                  child: ListTile(
                    leading: const Icon(Icons.ac_unit),
                    title: Text(
                      heatWarning
                          ? 'Heat Advisory Active'
                          : 'Low-Spoon Mode Active',
                    ),
                    subtitle: Text(
                      heatWarning
                          ? 'Cooling-friendly and seated routines are prioritized. Keep chilled water nearby and stop early if symptoms rise.'
                          : 'Gentle seated stretches and breathwork are prioritized today. Pace yourself and finish early anytime.',
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
              Card(
                child: ListTile(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  leading: const IconBadge(icon: Icons.timer_outlined),
                  title: const Text('Weekly Active Movement'),
                  subtitle: Text(
                    '$weeklyMinutes min across the last 7 days',
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SectionHeading(
                title: 'Mindful Pain & Stress Relief (MBCT)',
                subtitle: 'Audio-free zero-spoon sessions for pain, stress & sleep reset',
                icon: Icons.self_improvement,
                badgeColor: scheme.tertiaryContainer,
                iconColor: scheme.onTertiaryContainer,
              ),
              const SizedBox(height: 8),
              ...mindfulnessList.map(
                (routine) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _RoutineCard(
                    routine: routine,
                    onStart: () => _startGuidedRoutine(context, ref, routine),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const SectionHeading(
                title: 'Guided MS-Friendly Routines',
                icon: Icons.directions_run,
              ),
              const SizedBox(height: 8),
              ...movementList.map(
                (routine) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _RoutineCard(
                    routine: routine,
                    onStart: () => _startGuidedRoutine(context, ref, routine),
                  ),
                ),
              ),
            ],
            endChildren: [
              const SectionHeading(
                title: 'Recent Exercise History',
                icon: Icons.history,
              ),
              const SizedBox(height: 8),
              if (logs.isEmpty)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      'No workouts logged yet. Try a gentle routine above or tap "Log Workout".',
                    ),
                  ),
                )
              else
                ...logs.take(15).map((log) {
                  return Card(
                    child: ListTile(
                      leading: const Icon(Icons.fitness_center),
                      title: Text(log.title),
                      subtitle: Text(
                        '${AppDateFormats.mMMdJm.format(log.completedAt)}'
                        ' • ${log.durationMinutes} min'
                        ' • Effort ${log.effortLevel}/5'
                        '${log.spoonsUsed > 0 ? ' • ${log.spoonsUsed} spoon(s)' : ''}',
                      ),
                      trailing: IconButton(
                        tooltip: 'Delete exercise entry',
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => ref
                            .read(databaseProvider)
                            .deleteExerciseLog(log.id),
                      ),
                    ),
                  );
                }),
              const SizedBox(height: 80),
            ],
          );
        },
      ),
    );
  }

  Future<void> _startGuidedRoutine(
    BuildContext context,
    WidgetRef ref,
    ExerciseRoutine routine,
  ) async {
    final result = await showDialog<_GuidedOutcome>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => _GuidedRoutineDialog(routine: routine),
    );
    if (result == null || !context.mounted) return;

    await _confirmAndSaveSession(
      context: context,
      ref: ref,
      title: routine.title,
      category: routine.category,
      durationMinutes: result.elapsedMinutes,
      defaultSpoons: routine.estimatedSpoons,
    );
  }

  Future<void> _confirmAndSaveSession({
    required BuildContext context,
    required WidgetRef ref,
    required String title,
    required String category,
    required int durationMinutes,
    required int defaultSpoons,
  }) async {
    int effort = 2;
    int spoons = defaultSpoons;
    bool deductSpoons = defaultSpoons > 0;
    final notesCtrl = TextEditingController();

    try {
      await showDialog<void>(
        context: context,
        builder: (ctx) => StatefulBuilder(
          builder: (ctx, setState) => AlertDialog(
            title: const Text('Save Completed Movement'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('$title ($durationMinutes min)'),
                  const SizedBox(height: 12),
                  Text('Effort level: $effort / 5'),
                  Slider(
                    value: effort.toDouble(),
                    min: 1,
                    max: 5,
                    divisions: 4,
                    onChanged: (v) => setState(() => effort = v.round()),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text('Deduct $spoons spoon(s) from today'),
                    value: deductSpoons,
                    onChanged: (v) => setState(() => deductSpoons = v),
                  ),
                  TextField(
                    controller: notesCtrl,
                    decoration: const InputDecoration(
                      labelText: 'How did you feel? (optional)',
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Discard'),
              ),
              FilledButton(
                onPressed: () async {
                  final usedSpoons = deductSpoons ? spoons : 0;
                  await _persistExerciseLog(
                    ref: ref,
                    title: title,
                    category: category,
                    durationMinutes: durationMinutes,
                    effortLevel: effort,
                    spoonsUsed: usedSpoons,
                    notes: notesCtrl.text.trim(),
                  );
                  if (ctx.mounted) Navigator.pop(ctx);
                },
                child: const Text('Save Log'),
              ),
            ],
          ),
        ),
      );
    } finally {
      notesCtrl.dispose();
    }
  }

  Future<void> _showManualLogDialog(BuildContext context, WidgetRef ref) async {
    final titleCtrl = TextEditingController();
    final durationCtrl = TextEditingController(text: '15');
    final spoonsCtrl = TextEditingController(text: '1');
    final notesCtrl = TextEditingController();
    String category = 'custom';
    int effort = 2;
    bool deductSpoons = true;

    try {
      await showDialog<void>(
        context: context,
        builder: (ctx) => StatefulBuilder(
          builder: (ctx, setState) => AlertDialog(
            title: const Text('Log Workout / Activity'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: titleCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Activity (e.g. Walk, Physio, Swimming)',
                    ),
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    initialValue: category,
                    decoration: const InputDecoration(labelText: 'Category'),
                    items: const [
                      DropdownMenuItem(value: 'custom', child: Text('Custom / General')),
                      DropdownMenuItem(value: 'stretching', child: Text('Stretching')),
                      DropdownMenuItem(value: 'seated', child: Text('Seated / Chair')),
                      DropdownMenuItem(value: 'balance', child: Text('Balance & Core')),
                      DropdownMenuItem(value: 'breathwork', child: Text('Breathwork')),
                      DropdownMenuItem(value: 'mindfulness', child: Text('Mindfulness / MBCT')),
                    ],
                    onChanged: (v) {
                      if (v != null) setState(() => category = v);
                    },
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: durationCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Minutes',
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: spoonsCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Spoon Cost',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Text('Effort: '),
                      Expanded(
                        child: Slider(
                          value: effort.toDouble(),
                          min: 1,
                          max: 5,
                          divisions: 4,
                          label: '$effort',
                          onChanged: (v) => setState(() => effort = v.round()),
                        ),
                      ),
                    ],
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Deduct from today\'s spoons'),
                    value: deductSpoons,
                    onChanged: (v) => setState(() => deductSpoons = v),
                  ),
                  TextField(
                    controller: notesCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Notes (optional)',
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () async {
                  final title = titleCtrl.text.trim();
                  if (title.isEmpty) return;
                  final mins =
                      (int.tryParse(durationCtrl.text.trim()) ?? 15).clamp(1, 600);
                  final spoonCost = deductSpoons
                      ? (int.tryParse(spoonsCtrl.text.trim()) ?? 0).clamp(0, 20)
                      : 0;
                  await _persistExerciseLog(
                    ref: ref,
                    title: title,
                    category: category,
                    durationMinutes: mins,
                    effortLevel: effort,
                    spoonsUsed: spoonCost,
                    notes: notesCtrl.text.trim(),
                  );
                  if (ctx.mounted) Navigator.pop(ctx);
                },
                child: const Text('Save'),
              ),
            ],
          ),
        ),
      );
    } finally {
      titleCtrl.dispose();
      durationCtrl.dispose();
      spoonsCtrl.dispose();
      notesCtrl.dispose();
    }
  }

  Future<void> _persistExerciseLog({
    required WidgetRef ref,
    required String title,
    required String category,
    required int durationMinutes,
    required int effortLevel,
    required int spoonsUsed,
    required String notes,
  }) async {
    final db = ref.read(databaseProvider);
    final now = DateTime.now();
    await db.addExerciseLog(
      ExerciseLogsCompanion.insert(
        completedAt: now,
        title: title,
        category: Value(category),
        durationMinutes: durationMinutes,
        effortLevel: Value(effortLevel),
        spoonsUsed: Value(spoonsUsed),
        notes: Value(notes),
      ),
    );
    if (spoonsUsed > 0) {
      final pacing = await db.getOrCreateTodayPacing(now);
      await db.updatePacing(
        pacing.id,
        spoonsUsed: pacing.spoonsUsed + spoonsUsed,
      );
    }
    await db.awardCompanionCare(
      xpDelta: 20,
      treatsDelta: 1,
      happinessDelta: 8,
    );
  }
}

class _RoutineCard extends StatelessWidget {
  const _RoutineCard({
    required this.routine,
    required this.onStart,
  });

  final ExerciseRoutine routine;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    routine.title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                Text('~${routine.totalMinutes} min'),
              ],
            ),
            const SizedBox(height: 6),
            Text(routine.description),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                Chip(label: Text('${routine.estimatedSpoons} Spoon(s)')),
                if (routine.isSeatedFriendly)
                  const Chip(label: Text('Seated-Friendly')),
                if (routine.isCoolingFriendly)
                  const Chip(label: Text('Cooling-Friendly')),
              ],
            ),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton.icon(
                onPressed: onStart,
                icon: const Icon(Icons.play_arrow),
                label: const Text('Start Guided'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GuidedOutcome {
  const _GuidedOutcome({required this.elapsedMinutes});
  final int elapsedMinutes;
}

class _GuidedRoutineDialog extends StatefulWidget {
  const _GuidedRoutineDialog({required this.routine});

  final ExerciseRoutine routine;

  @override
  State<_GuidedRoutineDialog> createState() => _GuidedRoutineDialogState();
}

class _GuidedRoutineDialogState extends State<_GuidedRoutineDialog> {
  Timer? _timer;
  int _stepIndex = 0;
  bool _inRest = false;
  bool _paused = false;
  int _secondsRemaining = 0;
  int _totalActiveSeconds = 0;

  ExerciseStep get _currentStep => widget.routine.steps[_stepIndex];

  @override
  void initState() {
    super.initState();
    _secondsRemaining = _currentStep.durationSeconds;
    _startTicker();
  }

  void _startTicker() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_paused || !mounted) return;
      setState(() {
        if (!_inRest) {
          _totalActiveSeconds++;
        }
        if (_secondsRemaining > 1) {
          _secondsRemaining--;
        } else {
          _advancePhase();
        }
      });
    });
  }

  void _advancePhase() {
    if (!_inRest && _currentStep.restSeconds > 0) {
      _inRest = true;
      _secondsRemaining = _currentStep.restSeconds;
      return;
    }
    if (_stepIndex + 1 < widget.routine.steps.length) {
      _stepIndex++;
      _inRest = false;
      _secondsRemaining = _currentStep.durationSeconds;
    } else {
      _finishAndReturn();
    }
  }

  void _finishAndReturn() {
    _timer?.cancel();
    final mins = (_totalActiveSeconds / 60).ceil().clamp(1, 120);
    Navigator.of(context).pop(_GuidedOutcome(elapsedMinutes: mins));
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _breathPhaseCue() {
    final cycle = _totalActiveSeconds % 12;
    if (cycle < 4) return 'Breathe in slowly... (4s)';
    if (cycle < 6) return 'Soft hold... (2s)';
    return 'Long gentle exhale... (6s)';
  }

  @override
  Widget build(BuildContext context) {
    final stepCount = widget.routine.steps.length;
    final showBreathPacer = !_inRest &&
        (widget.routine.category == 'mindfulness' ||
            widget.routine.category == 'breathwork');
    final stepProgress = _currentStep.durationSeconds > 0
        ? (1.0 -
                ((_inRest
                        ? _secondsRemaining /
                            (_currentStep.restSeconds > 0
                                ? _currentStep.restSeconds
                                : 1)
                        : _secondsRemaining / _currentStep.durationSeconds)))
            .clamp(0.0, 1.0)
        : 0.0;

    return AlertDialog(
      title: Text(
        _inRest
            ? 'Rest & Sip Water'
            : 'Step ${_stepIndex + 1} of $stepCount: ${_currentStep.title}',
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              '${(_secondsRemaining ~/ 60).toString().padLeft(2, '0')}:${(_secondsRemaining % 60).toString().padLeft(2, '0')}',
              style: Theme.of(context).textTheme.displaySmall,
            ),
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(value: stepProgress),
          if (showBreathPacer) ...[
            const SizedBox(height: 10),
            Center(
              child: MetricPill(
                icon: Icons.air,
                label: _breathPhaseCue(),
                backgroundColor:
                    Theme.of(context).colorScheme.tertiaryContainer,
                foregroundColor:
                    Theme.of(context).colorScheme.onTertiaryContainer,
              ),
            ),
          ],
          const SizedBox(height: 12),
          if (_inRest)
            const Text(
              'Take a slow breath, check your body temperature, and relax before the next movement.',
            )
          else ...[
            Text(_currentStep.instruction),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Theme.of(context)
                    .colorScheme
                    .surfaceContainerHighest
                    .withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                'Seated option: ${_currentStep.seatedModification}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () => setState(() => _paused = !_paused),
          child: Text(_paused ? 'Resume' : 'Pause'),
        ),
        TextButton(
          onPressed: () => setState(_advancePhase),
          child: const Text('Skip'),
        ),
        FilledButton(
          onPressed: _finishAndReturn,
          child: const Text('Finish & Log'),
        ),
      ],
    );
  }
}
