import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/database/app_database.dart';
import '../../core/layout/foldable_layout.dart';
import '../../core/providers.dart';
import '../pacing/pacing_logic.dart';
import 'morning_checkin_logic.dart';

final todayMorningCheckInProvider = StreamProvider<MorningCheckIn?>((ref) {
  return ref
      .watch(databaseProvider)
      .watchTodayMorningCheckIn(ref.watch(localDayProvider));
});

final recentMorningCheckInsProvider =
    StreamProvider<List<MorningCheckIn>>((ref) {
  return ref.watch(databaseProvider).watchRecentMorningCheckIns();
});

class MorningCheckInScreen extends ConsumerStatefulWidget {
  const MorningCheckInScreen({super.key});

  @override
  ConsumerState<MorningCheckInScreen> createState() =>
      _MorningCheckInScreenState();
}

class _MorningCheckInScreenState extends ConsumerState<MorningCheckInScreen> {
  final _todoCtrl = TextEditingController();

  int _bedtimeMinutes = 22 * 60 + 30; // 10:30 PM
  int _wakeTimeMinutes = 6 * 60 + 45; // 6:45 AM
  int _sleepOnsetMinutes = 15;
  int _awakeningsCount = 0;
  int _wasoMinutes = 0;
  int _sleepQuality = 3;
  int _refreshedScore = 3;
  int _energyLevel = 3;
  int _readinessLevel = 3;
  final Set<String> _selectedDisruptors = {};
  final List<({String title, TaskPriority priority})> _todos = [];
  TaskPriority _nextTodoPriority = TaskPriority.must;
  bool _syncTodosToMissions = true;
  bool _syncTodosToPacing = true;
  bool _initializedFromExisting = false;

  @override
  void dispose() {
    _todoCtrl.dispose();
    super.dispose();
  }

  void _hydrateFromExisting(MorningCheckIn? existing) {
    if (_initializedFromExisting || existing == null) return;
    _initializedFromExisting = true;
    _bedtimeMinutes = existing.bedtimeMinutes;
    _wakeTimeMinutes = existing.wakeTimeMinutes;
    _sleepOnsetMinutes = existing.sleepOnsetMinutes;
    _awakeningsCount = existing.awakeningsCount;
    _wasoMinutes = existing.wasoMinutes;
    _sleepQuality = existing.sleepQuality.clamp(1, 5);
    _refreshedScore = existing.refreshedScore.clamp(1, 5);
    _energyLevel = existing.energyLevel.clamp(1, 5);
    _readinessLevel = existing.readinessLevel.clamp(1, 5);
    _selectedDisruptors
      ..clear()
      ..addAll(_decodeStringList(existing.disruptorsJson));
    _todos
      ..clear()
      ..addAll(_decodeTodos(existing.todosJson));
  }

  static List<String> _decodeStringList(String raw) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded.map((e) => e.toString()).toList();
      }
    } catch (_) {}
    return const [];
  }

  static List<({String title, TaskPriority priority})> _decodeTodos(
    String raw,
  ) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        final items = <({String title, TaskPriority priority})>[];
        for (final entry in decoded) {
          if (entry is Map) {
            final title = (entry['title'] ?? '').toString().trim();
            final prio = TaskPriority.fromId(
              (entry['priority'] ?? 'must').toString(),
            );
            if (title.isNotEmpty) {
              items.add((title: title, priority: prio));
            }
          } else {
            final title = entry.toString().trim();
            if (title.isNotEmpty) {
              items.add((title: title, priority: TaskPriority.must));
            }
          }
        }
        return items;
      }
    } catch (_) {}
    return const [];
  }

  Future<void> _pickClockTime({required bool isBedtime}) async {
    final current = isBedtime ? _bedtimeMinutes : _wakeTimeMinutes;
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: current ~/ 60, minute: current % 60),
    );
    if (picked == null) return;
    setState(() {
      final mins = picked.hour * 60 + picked.minute;
      if (isBedtime) {
        _bedtimeMinutes = mins;
      } else {
        _wakeTimeMinutes = mins;
      }
    });
  }

  void _addTodo() {
    final text = _todoCtrl.text.trim();
    if (text.isEmpty || _todos.length >= 3) return;
    setState(() {
      _todos.add((title: text, priority: _nextTodoPriority));
      _todoCtrl.clear();
    });
  }

  Future<void> _save() async {
    final db = ref.read(databaseProvider);
    final isFirstToday = await db.saveMorningCheckIn(
      now: DateTime.now(),
      bedtimeMinutes: _bedtimeMinutes,
      wakeTimeMinutes: _wakeTimeMinutes,
      sleepOnsetMinutes: _sleepOnsetMinutes,
      awakeningsCount: _awakeningsCount,
      wasoMinutes: _awakeningsCount > 0 ? _wasoMinutes : 0,
      sleepQuality: _sleepQuality,
      refreshedScore: _refreshedScore,
      energyLevel: _energyLevel,
      readinessLevel: _readinessLevel,
      disruptors: _selectedDisruptors.toList(),
      todos: _todos.map((e) => e.title).toList(),
      prioritizedTodos: _todos
          .map((e) => (title: e.title, priority: e.priority.id))
          .toList(),
      syncTodosToMissions: _syncTodosToMissions,
      syncTodosToPacing: _syncTodosToPacing,
    );
    if (!mounted) return;
    final rewardNote = isFirstToday
        ? 'Morning Check-In saved! +15 XP & +1 treat.'
        : 'Morning Check-In updated!';
    final missionNote =
        (_syncTodosToMissions || _syncTodosToPacing) && _todos.isNotEmpty
            ? ' Prioritized to-dos synced.'
            : '';
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$rewardNote$missionNote')),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final todayAsync = ref.watch(todayMorningCheckInProvider);
    final recent = ref.watch(recentMorningCheckInsProvider).value ?? [];
    _hydrateFromExisting(todayAsync.value);

    final sleep = MorningCheckInLogic.calculateSleepMetrics(
      bedtimeMinutes: _bedtimeMinutes,
      wakeTimeMinutes: _wakeTimeMinutes,
      sleepOnsetMinutes: _sleepOnsetMinutes,
      wasoMinutes: _awakeningsCount > 0 ? _wasoMinutes : 0,
    );
    final summary = MorningCheckInLogic.buildReadinessSummary(
      sleep: sleep,
      sleepQuality: _sleepQuality,
      energyLevel: _energyLevel,
      readinessLevel: _readinessLevel,
    );
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Morning Check-In')),
      body: AdaptiveContentContainer(
        child: ListView(
          padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.bedtime_outlined),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          '1. Sleep Time & Continuity',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Based on Consensus Sleep Diary morning items.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _pickClockTime(isBedtime: true),
                          icon: const Icon(Icons.nights_stay_outlined, size: 18),
                          label: Text(
                            'Bed: ${MorningCheckInLogic.formatClockMinutes(_bedtimeMinutes)}',
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _pickClockTime(isBedtime: false),
                          icon: const Icon(Icons.wb_sunny_outlined, size: 18),
                          label: Text(
                            'Wake: ${MorningCheckInLogic.formatClockMinutes(_wakeTimeMinutes)}',
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'How long did it take to fall asleep?',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [10, 20, 45, 60].map((mins) {
                      final label = mins == 10
                          ? '<15 min'
                          : mins == 60
                              ? '60+ min'
                              : '$mins min';
                      return ChoiceChip(
                        label: Text(label),
                        selected: _sleepOnsetMinutes == mins,
                        onSelected: (_) =>
                            setState(() => _sleepOnsetMinutes = mins),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Times woken during sleep: $_awakeningsCount',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                      IconButton.outlined(
                        tooltip: 'Decrease awakenings',
                        onPressed: _awakeningsCount > 0
                            ? () => setState(() {
                                  _awakeningsCount--;
                                  if (_awakeningsCount == 0) _wasoMinutes = 0;
                                })
                            : null,
                        icon: const Icon(Icons.remove),
                      ),
                      const SizedBox(width: 4),
                      IconButton.outlined(
                        tooltip: 'Increase awakenings',
                        onPressed: _awakeningsCount < 6
                            ? () => setState(() {
                                  _awakeningsCount++;
                                  if (_wasoMinutes == 0) _wasoMinutes = 15;
                                })
                            : null,
                        icon: const Icon(Icons.add),
                      ),
                    ],
                  ),
                  if (_awakeningsCount > 0) ...[
                    const SizedBox(height: 8),
                    Text(
                      'Total time awake during the night:',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [10, 20, 45, 75].map((mins) {
                        return ChoiceChip(
                          label: Text('$mins min'),
                          selected: _wasoMinutes == mins,
                          onSelected: (_) =>
                              setState(() => _wasoMinutes = mins),
                        );
                      }).toList(),
                    ),
                  ],
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: scheme.primaryContainer.withValues(alpha: 0.45),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Estimated Sleep: ${MorningCheckInLogic.formatDuration(sleep.totalSleepMinutes)} • '
                      'In Bed: ${MorningCheckInLogic.formatDuration(sleep.timeInBedMinutes)} • '
                      'Efficiency: ${sleep.sleepEfficiencyPercent}%',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ],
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
                  Row(
                    children: [
                      const Icon(Icons.hotel_class_outlined),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          '2. Sleep Quality & MS Factors',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'How would you rate the quality of your sleep? '
                    '(${MorningCheckInLogic.sleepQualityLabels[_sleepQuality - 1]})',
                  ),
                  const SizedBox(height: 6),
                  _FivePointSelector(
                    value: _sleepQuality,
                    onChanged: (v) => setState(() => _sleepQuality = v),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'How rested or refreshed do you feel? '
                    '(${MorningCheckInLogic.refreshedLabels[_refreshedScore - 1]})',
                  ),
                  const SizedBox(height: 6),
                  _FivePointSelector(
                    value: _refreshedScore,
                    onChanged: (v) => setState(() => _refreshedScore = v),
                  ),
                  const SizedBox(height: 12),
                  const Text('What affected your sleep? (optional)'),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: MorningCheckInLogic.msSleepDisruptors.map((d) {
                      final selected = _selectedDisruptors.contains(d);
                      return FilterChip(
                        label: Text(d),
                        selected: selected,
                        onSelected: (v) => setState(() {
                          if (v) {
                            _selectedDisruptors.add(d);
                          } else {
                            _selectedDisruptors.remove(d);
                          }
                        }),
                      );
                    }).toList(),
                  ),
                ],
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
                  Row(
                    children: [
                      const Icon(Icons.bolt_outlined),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          '3. Morning Energy & Readiness',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Amount of energy right now: '
                    '${MorningCheckInLogic.energyLabels[_energyLevel - 1]}',
                  ),
                  const SizedBox(height: 6),
                  _FivePointSelector(
                    value: _energyLevel,
                    onChanged: (v) => setState(() => _energyLevel = v),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Readiness for the day: '
                    '${MorningCheckInLogic.readinessLabels[_readinessLevel - 1]}',
                  ),
                  const SizedBox(height: 6),
                  _FivePointSelector(
                    value: _readinessLevel,
                    onChanged: (v) => setState(() => _readinessLevel = v),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: scheme.secondaryContainer.withValues(alpha: 0.45),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(summary),
                  ),
                ],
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
                  Row(
                    children: [
                      const Icon(Icons.checklist_outlined),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          '4. Optional To-Do List (Up to 3)',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Tag priorities (Must Do / Nice to Do / Delegate) so today’s Stamina Planner & Daily Missions focus on what matters most.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: TaskPriority.values.map((p) {
                      return ChoiceChip(
                        label: Text(p.label),
                        selected: _nextTodoPriority == p,
                        onSelected: (_) =>
                            setState(() => _nextTodoPriority = p),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _todoCtrl,
                          enabled: _todos.length < 3,
                          decoration: const InputDecoration(
                            labelText: 'Add a gentle goal for today',
                            border: OutlineInputBorder(),
                          ),
                          onSubmitted: (_) => _addTodo(),
                        ),
                      ),
                      const SizedBox(width: 8),
                      FilledButton.tonal(
                        onPressed: _todos.length < 3 ? _addTodo : null,
                        child: const Text('Add'),
                      ),
                    ],
                  ),
                  if (_todos.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: _todos.asMap().entries.map((entry) {
                        return InputChip(
                          label: Text(
                            '${entry.value.title} (${entry.value.priority.label})',
                          ),
                          onDeleted: () =>
                              setState(() => _todos.removeAt(entry.key)),
                        );
                      }).toList(),
                    ),
                  ],
                  const SizedBox(height: 6),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Use to-dos in today’s Daily Missions'),
                    subtitle: const Text(
                      'Completed missions stay untouched; open slots adapt to your morning check-in.',
                    ),
                    value: _syncTodosToMissions,
                    onChanged: (v) => setState(() => _syncTodosToMissions = v),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Also add to Stamina Task Planner'),
                    subtitle: const Text(
                      'Adds new prioritized goals to today’s Spoon budget card.',
                    ),
                    value: _syncTodosToPacing,
                    onChanged: (v) => setState(() => _syncTodosToPacing = v),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _save,
              icon: const Icon(Icons.check_circle_outline),
              label: Text(
                todayAsync.value == null
                    ? 'Save Morning Check-In (+15 XP & +1 Treat)'
                    : 'Update Today’s Morning Check-In',
              ),
            ),
          ),
          if (recent.isNotEmpty) ...[
            const SizedBox(height: 24),
            Text(
              'Recent Morning Check-Ins',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            ...recent.map((m) {
              final metrics = MorningCheckInLogic.calculateSleepMetrics(
                bedtimeMinutes: m.bedtimeMinutes,
                wakeTimeMinutes: m.wakeTimeMinutes,
                sleepOnsetMinutes: m.sleepOnsetMinutes,
                wasoMinutes: m.wasoMinutes,
              );
              return Card(
                child: ListTile(
                  title: Text(DateFormat.MMMd().format(m.createdAt)),
                  subtitle: Text(
                    'Sleep ${MorningCheckInLogic.formatDuration(metrics.totalSleepMinutes)} '
                    '(${metrics.sleepEfficiencyPercent}%) • '
                    'Quality ${m.sleepQuality}/5 • Energy ${m.energyLevel}/5 • Ready ${m.readinessLevel}/5',
                  ),
                  trailing: IconButton(
                    tooltip: 'Delete morning check-in',
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => ref
                        .read(databaseProvider)
                        .deleteMorningCheckIn(m.id),
                  ),
                ),
              );
            }),
          ],
          const SizedBox(height: 24),
        ],
      ),
    ),
    );
  }
}

class _FivePointSelector extends StatelessWidget {
  const _FivePointSelector({
    required this.value,
    required this.onChanged,
  });

  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: SegmentedButton<int>(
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
    );
  }
}
