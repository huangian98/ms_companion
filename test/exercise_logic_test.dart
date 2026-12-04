import 'package:flutter_test/flutter_test.dart';
import 'package:ms_companion/core/database/app_database.dart';
import 'package:ms_companion/features/exercise/exercise_catalog.dart';

void main() {
  group('ExerciseLogic', () {
    test('weeklyActiveMinutes sums logs within last 7 days only', () {
      final now = DateTime(2026, 12, 4, 12, 0);
      final logs = [
        ExerciseLog(
          id: 1,
          completedAt: now.subtract(const Duration(days: 1)),
          title: 'Stretch',
          category: 'stretching',
          durationMinutes: 10,
          effortLevel: 2,
          spoonsUsed: 1,
          notes: '',
        ),
        ExerciseLog(
          id: 2,
          completedAt: now.subtract(const Duration(days: 5)),
          title: 'Walk',
          category: 'custom',
          durationMinutes: 20,
          effortLevel: 3,
          spoonsUsed: 2,
          notes: '',
        ),
        ExerciseLog(
          id: 3,
          completedAt: now.subtract(const Duration(days: 10)),
          title: 'Old Session',
          category: 'custom',
          durationMinutes: 30,
          effortLevel: 3,
          spoonsUsed: 2,
          notes: '',
        ),
      ];
      expect(ExerciseLogic.weeklyActiveMinutes(logs, now: now), 30);
    });

    test('prioritizedRoutines puts cooling & seated routines first on hot/low-spoon days', () {
      final prioritized = ExerciseLogic.prioritizedRoutines(
        heatWarning: true,
        lowSpoon: true,
      );
      expect(prioritized.first.isCoolingFriendly, isTrue);
      expect(prioritized.first.isSeatedFriendly, isTrue);
      expect(prioritized.last.isSeatedFriendly, isFalse);
    });
  });
}
