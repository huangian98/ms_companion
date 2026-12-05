import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/database/app_database.dart';
import '../../core/layout/foldable_layout.dart';
import '../../core/providers.dart';
import '../../core/theme/ui_components.dart';
import '../heat/heat_banner.dart';
import 'pacing_logic.dart';

final todayPacingProvider = StreamProvider<PacingLog?>((ref) {
  return ref.watch(databaseProvider).watchTodayPacing(DateTime.now());
});

final todayPacingTasksProvider = StreamProvider<List<PacingTask>>((ref) {
  return ref.watch(databaseProvider).watchTodayPacingTasks(DateTime.now());
});

/// Daily Energy ("Spoon") Task Planner, Hydration & Invisible Fatigue Share card.
class PacingCard extends ConsumerWidget {
  const PacingCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(profileStreamProvider);
    final pacingAsync = ref.watch(todayPacingProvider);
    final tasks = ref.watch(todayPacingTasksProvider).value ?? [];
    final lowSpoon = ref.watch(lowSpoonModeProvider);
    final heatWarning = ref.watch(currentHeatProvider).value?.isWarning ?? false;

    final budget = profileAsync.value?.dailySpoonBudget ?? 12;
    final goalMl = profileAsync.value?.dailyHydrationGoalMl ?? 2000;
    final pacing = pacingAsync.value;
    final spoonsUsed = pacing?.spoonsUsed ?? 0;
    final hydrationMl = pacing?.hydrationMl ?? 0;
    final remaining = (budget - spoonsUsed).clamp(0, budget);
    final planned = PacingLogic.plannedSpoons(tasks);
    final overBudget = PacingLogic.isOverBudget(planned, budget);

    final scheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeading(
              title: 'Daily Pacing & Hydration',
              icon: Icons.bolt_outlined,
              trailing: IconButton.filledTonal(
                tooltip: 'Share & Ask for Help',
                onPressed: () => _showSupportShareSheet(
                  context,
                  remainingSpoons: remaining,
                  budget: budget,
                  heatWarning: heatWarning,
                  lowSpoon: lowSpoon,
                  tasks: tasks,
                ),
                icon: const Icon(Icons.share_outlined, size: 18),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Spoons left: $remaining / $budget',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton.filledTonal(
                        tooltip: 'Use 1 spoon',
                        onPressed: () async {
                          final db = ref.read(databaseProvider);
                          final log =
                              await db.getOrCreateTodayPacing(DateTime.now());
                          await db.updatePacing(
                            log.id,
                            spoonsUsed: log.spoonsUsed + 1,
                          );
                        },
                        icon: const Icon(Icons.remove),
                      ),
                      const SizedBox(width: 4),
                      IconButton.outlined(
                        tooltip: 'Restore 1 spoon',
                        onPressed: () async {
                          final db = ref.read(databaseProvider);
                          final log =
                              await db.getOrCreateTodayPacing(DateTime.now());
                          if (log.spoonsUsed > 0) {
                            await db.updatePacing(
                              log.id,
                              spoonsUsed: log.spoonsUsed - 1,
                            );
                          }
                        },
                        icon: const Icon(Icons.add),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  LinearProgressIndicator(
                    value: budget > 0 ? remaining / budget : 0,
                    color: scheme.secondary,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      alignment: WrapAlignment.spaceBetween,
                      children: [
                        Text(
                          'Hydration: $hydrationMl / $goalMl mL',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        Wrap(
                          spacing: 4,
                          runSpacing: 4,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            IconButton.outlined(
                              tooltip: 'Undo 250 mL',
                              onPressed: hydrationMl <= 0
                                  ? null
                                  : () async {
                                      final db = ref.read(databaseProvider);
                                      final log = await db
                                          .getOrCreateTodayPacing(
                                              DateTime.now());
                                      final next = (log.hydrationMl - 250)
                                          .clamp(0, 20000);
                                      await db.updatePacing(
                                        log.id,
                                        hydrationMl: next,
                                      );
                                    },
                              icon: const Icon(Icons.remove),
                            ),
                            FilledButton.tonal(
                              onPressed: () async {
                                final db = ref.read(databaseProvider);
                                final log = await db
                                    .getOrCreateTodayPacing(DateTime.now());
                                await db.updatePacing(
                                  log.id,
                                  hydrationMl: log.hydrationMl + 250,
                                );
                              },
                              child: const Text('+250 mL'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                  LinearProgressIndicator(
                    value:
                        goalMl > 0 ? (hydrationMl / goalMl).clamp(0.0, 1.0) : 0,
                  ),
                ],
              ),
            ),
            const Divider(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    'Stamina Task Planner ($planned/$budget planned)',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                const SizedBox(width: 8),
                TextButton.icon(
                  onPressed: () => _showAddTaskDialog(context, ref),
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Plan Task'),
                ),
              ],
            ),
            if (overBudget)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Planned tasks exceed your daily Spoon budget — consider pacing or postponing one.',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (PacingLogic.deferrableTasks(tasks).isNotEmpty) ...[
                      const SizedBox(height: 6),
                      OutlinedButton.icon(
                        onPressed: () async {
                          final moved = await ref
                              .read(databaseProvider)
                              .deferOptionalTasksToTomorrow(DateTime.now());
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Moved $moved optional task(s) to tomorrow.',
                                ),
                              ),
                            );
                          }
                        },
                        icon: const Icon(Icons.next_plan_outlined, size: 18),
                        label: const Text('Move Optional Tasks to Tomorrow'),
                      ),
                    ],
                  ],
                ),
              ),
            if (tasks.isEmpty)
              const Text(
                'Plan daily activities with Spoon credits, priority & load tags.',
              )
            else
              ...PacingLogic.sortByPriority(tasks).map(
                (t) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  leading: IconButton(
                    tooltip: t.isCompleted
                        ? 'Completed'
                        : 'Complete & calibrate effort',
                    icon: Icon(
                      t.isCompleted
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                      color: t.isCompleted ? Colors.teal : null,
                    ),
                    onPressed: t.isCompleted
                        ? null
                        : () => _completeWithCalibration(
                              context,
                              ref,
                              t,
                              heatWarning,
                            ),
                  ),
                  title: Text(
                    t.title,
                    style: TextStyle(
                      decoration: t.isCompleted
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                  subtitle: Text(
                    '${TaskPriority.fromId(t.priority).label.toUpperCase()} • '
                    '${t.loadType.toUpperCase()} • '
                    '${t.isCompleted ? 'Actual ${t.actualSpoons ?? t.estimatedSpoons} (est ${t.estimatedSpoons})' : '${t.estimatedSpoons} spoon(s)'}'
                    '${t.heatWarningActive ? ' • Heat day' : ''}',
                  ),
                  trailing: IconButton(
                    tooltip: 'Delete task',
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () =>
                        ref.read(databaseProvider).deletePacingTask(t.id),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _showSupportShareSheet(
    BuildContext context, {
    required int remainingSpoons,
    required int budget,
    required bool heatWarning,
    required bool lowSpoon,
    required List<PacingTask> tasks,
  }) async {
    final delegatable = PacingLogic.deferrableTasks(tasks);
    final firstTaskTitle = delegatable.isNotEmpty ? delegatable.first.title : null;
    final templates = PacingLogic.buildSupportTemplates(
      remainingSpoons: remainingSpoons,
      budget: budget,
      heatWarning: heatWarning,
      lowSpoon: lowSpoon,
      delegatableTaskTitle: firstTaskTitle,
    );

    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      constraints: kFoldableSheetConstraints,
      builder: (ctx) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
          children: [
            Text(
              'Support & Ask for Help',
              style: Theme.of(ctx).textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            Text(
              'Ready-to-send low-spoon messages for family, friends, or helpers.',
              style: Theme.of(ctx).textTheme.bodySmall,
            ),
            const SizedBox(height: 10),
            ...templates.map(
              (t) => Card(
                child: ListTile(
                  title: Text(t.title),
                  subtitle: Text('${t.subtitle}\n"${t.message}"'),
                  isThreeLine: true,
                  trailing: const Icon(Icons.share_outlined),
                  onTap: () {
                    Navigator.pop(ctx);
                    SharePlus.instance.share(ShareParams(text: t.message));
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showAddTaskDialog(BuildContext context, WidgetRef ref) async {
    final titleCtrl = TextEditingController();
    String loadType = 'both';
    String priority = TaskPriority.must.id;
    int estimatedSpoons = 2;

    try {
      await showDialog<void>(
        context: context,
        builder: (ctx) => StatefulBuilder(
          builder: (ctx, setState) => AlertDialog(
            title: const Text('Plan Stamina Task'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: titleCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Activity (e.g. Shower, Groceries, Call)',
                    ),
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    initialValue: priority,
                    decoration: const InputDecoration(labelText: 'Priority'),
                    items: TaskPriority.values
                        .map(
                          (p) => DropdownMenuItem(
                            value: p.id,
                            child: Text(p.label),
                          ),
                        )
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => priority = v);
                    },
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    initialValue: loadType,
                    decoration: const InputDecoration(labelText: 'Energy Load'),
                    items: const [
                      DropdownMenuItem(value: 'physical', child: Text('Physical')),
                      DropdownMenuItem(
                          value: 'cognitive', child: Text('Cognitive')),
                      DropdownMenuItem(
                          value: 'both', child: Text('Physical & Cognitive')),
                    ],
                    onChanged: (v) {
                      if (v != null) setState(() => loadType = v);
                    },
                  ),
                  const SizedBox(height: 10),
                  Text('Estimated Spoons: $estimatedSpoons'),
                  Slider(
                    value: estimatedSpoons.toDouble(),
                    min: 1,
                    max: 6,
                    divisions: 5,
                    onChanged: (v) =>
                        setState(() => estimatedSpoons = v.round()),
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
                  await ref.read(databaseProvider).addPacingTask(
                        PacingTasksCompanion.insert(
                          date: DateTime.now(),
                          title: title,
                          priority: Value(priority),
                          loadType: Value(loadType),
                          estimatedSpoons: Value(estimatedSpoons),
                        ),
                      );
                  if (ctx.mounted) Navigator.pop(ctx);
                },
                child: const Text('Add'),
              ),
            ],
          ),
        ),
      );
    } finally {
      titleCtrl.dispose();
    }
  }

  Future<void> _completeWithCalibration(
    BuildContext context,
    WidgetRef ref,
    PacingTask task,
    bool heatWarning,
  ) async {
    final rating = await showDialog<String>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: Text('How was "${task.title}"?'),
        children: [
          SimpleDialogOption(
            onPressed: () => Navigator.pop(ctx, 'easier'),
            child: const Text('Easier than expected (-1 spoon)'),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.pop(ctx, 'expected'),
            child: const Text('As expected'),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.pop(ctx, 'harder'),
            child: const Text('Harder than expected (+1 spoon)'),
          ),
        ],
      ),
    );
    if (rating == null) return;

    final actual =
        PacingLogic.calibrateActualSpoons(task.estimatedSpoons, rating);
    final db = ref.read(databaseProvider);
    final now = DateTime.now();
    await db.completePacingTask(
      task.id,
      actualSpoons: actual,
      heatWarningActive: heatWarning,
    );
    final pacing = await db.getOrCreateTodayPacing(now);
    await db.updatePacing(pacing.id, spoonsUsed: pacing.spoonsUsed + actual);
    await db.awardCompanionCare(xpDelta: 10, treatsDelta: 1, happinessDelta: 5);
  }
}
