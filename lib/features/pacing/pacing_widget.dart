import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/app_database.dart';
import '../../core/providers.dart';

final todayPacingProvider = StreamProvider<PacingLog?>((ref) {
  return ref.watch(databaseProvider).watchTodayPacing(DateTime.now());
});

/// Daily Energy ("Spoon") & Hydration pacing card.
class PacingCard extends ConsumerWidget {
  const PacingCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(profileStreamProvider);
    final pacingAsync = ref.watch(todayPacingProvider);

    final budget = profileAsync.value?.dailySpoonBudget ?? 12;
    final goalMl = profileAsync.value?.dailyHydrationGoalMl ?? 2000;
    final pacing = pacingAsync.value;
    final spoonsUsed = pacing?.spoonsUsed ?? 0;
    final hydrationMl = pacing?.hydrationMl ?? 0;
    final remaining = (budget - spoonsUsed).clamp(0, budget);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Daily Pacing & Hydration',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Spoons left: $remaining / $budget'),
                      const SizedBox(height: 6),
                      LinearProgressIndicator(
                        value: budget > 0 ? remaining / budget : 0,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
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
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Hydration: $hydrationMl / $goalMl mL'),
                      const SizedBox(height: 6),
                      LinearProgressIndicator(
                        value: goalMl > 0
                            ? (hydrationMl / goalMl).clamp(0.0, 1.0)
                            : 0,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                IconButton.outlined(
                  tooltip: 'Undo 250 mL',
                  onPressed: hydrationMl <= 0
                      ? null
                      : () async {
                          final db = ref.read(databaseProvider);
                          final log =
                              await db.getOrCreateTodayPacing(DateTime.now());
                          final next = (log.hydrationMl - 250).clamp(0, 20000);
                          await db.updatePacing(
                            log.id,
                            hydrationMl: next,
                          );
                        },
                  icon: const Icon(Icons.remove),
                ),
                const SizedBox(width: 4),
                FilledButton.tonal(
                  onPressed: () async {
                    final db = ref.read(databaseProvider);
                    final log =
                        await db.getOrCreateTodayPacing(DateTime.now());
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
    );
  }
}
