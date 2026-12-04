import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/database/app_database.dart';
import '../../core/layout/foldable_layout.dart';
import '../../core/providers.dart';
import 'mfis_logic.dart';

final mfisCheckInsProvider = StreamProvider<List<MfisCheckIn>>((ref) {
  return ref.watch(databaseProvider).watchMfisCheckIns(limit: 30);
});

class MfisScreen extends ConsumerStatefulWidget {
  const MfisScreen({super.key});

  @override
  ConsumerState<MfisScreen> createState() => _MfisScreenState();
}

class _MfisScreenState extends ConsumerState<MfisScreen> {
  final List<int> _answers = List<int>.filled(MfisLogic.questions.length, 1);
  final _notesCtrl = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _saveCheckIn() async {
    setState(() => _saving = true);
    try {
      final scores = MfisLogic.computeScores(_answers);
      final db = ref.read(databaseProvider);
      await db.addMfisCheckIn(
        MfisCheckInsCompanion.insert(
          completedAt: DateTime.now(),
          totalScore: scores.total,
          physicalScore: scores.physical,
          cognitiveScore: scores.cognitive,
          psychosocialScore: scores.psychosocial,
          notes: Value(_notesCtrl.text.trim()),
        ),
      );
      await db.awardCompanionCare(xpDelta: 15, treatsDelta: 1, happinessDelta: 5);
      _notesCtrl.clear();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Saved MFIS-5 (${scores.total}/20 • ${MfisLogic.impactLabel(scores.total)})',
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
    final historyAsync = ref.watch(mfisCheckInsProvider);
    final preview = MfisLogic.computeScores(_answers);

    return Scaffold(
      appBar: AppBar(title: const Text('Fatigue Impact (MFIS-5)')),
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
                  Text(
                    'Modified Fatigue Impact Scale (MFIS-5)',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Because of your fatigue during the past 4 weeks, how often have you... (0 = Never, 4 = Almost Always)',
                  ),
                  const SizedBox(height: 14),
                  for (var i = 0; i < MfisLogic.questions.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${i + 1}. ${MfisLogic.questions[i].prompt}',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 6),
                          SegmentedButton<int>(
                            segments: const [
                              ButtonSegment(value: 0, label: Text('0')),
                              ButtonSegment(value: 1, label: Text('1')),
                              ButtonSegment(value: 2, label: Text('2')),
                              ButtonSegment(value: 3, label: Text('3')),
                              ButtonSegment(value: 4, label: Text('4')),
                            ],
                            selected: {_answers[i]},
                            onSelectionChanged: (s) =>
                                setState(() => _answers[i] = s.first),
                          ),
                        ],
                      ),
                    ),
                  Text(
                    'Score: ${preview.total}/20 (${MfisLogic.impactLabel(preview.total)}) • Physical ${preview.physical}/8 • Cognitive ${preview.cognitive}/8 • Psychosocial ${preview.psychosocial}/4',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _notesCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Notes (optional)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _saving ? null : _saveCheckIn,
                      child: Text(_saving ? 'Saving...' : 'Save MFIS-5 Check-In'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'MFIS-5 History',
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
                    child: Text('No MFIS-5 check-ins saved yet.'),
                  ),
                );
              }
              return Column(
                children: items.map((m) {
                  return Card(
                    child: ListTile(
                      leading: const Icon(Icons.battery_charging_full),
                      title: Text(
                        '${m.totalScore}/20 • ${MfisLogic.impactLabel(m.totalScore)}',
                      ),
                      subtitle: Text(
                        '${DateFormat.MMMd().add_jm().format(m.completedAt)}'
                        ' • Phys ${m.physicalScore}/8 • Cog ${m.cognitiveScore}/8 • Soc ${m.psychosocialScore}/4'
                        '${m.notes.isNotEmpty ? ' • ${m.notes}' : ''}',
                      ),
                      trailing: IconButton(
                        tooltip: 'Delete MFIS-5 entry',
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => ref
                            .read(databaseProvider)
                            .deleteMfisCheckIn(m.id),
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
