import 'package:flutter_test/flutter_test.dart';
import 'package:ms_companion/core/database/app_database.dart';
import 'package:ms_companion/features/pacing/pacing_logic.dart';
import 'package:ms_companion/features/symptoms/fatigue_factors_logic.dart';
import 'package:ms_companion/features/symptoms/mfis_logic.dart';

void main() {
  group('PacingLogic', () {
    test('sums planned & calibrated actual spoons and detects over-budget', () {
      final tasks = [
        PacingTask(
          id: 1,
          date: DateTime(2026, 12, 4),
          title: 'Groceries',
          loadType: 'both',
          priority: 'nice',
          estimatedSpoons: 3,
          actualSpoons: null,
          isCompleted: false,
          heatWarningActive: false,
        ),
        PacingTask(
          id: 2,
          date: DateTime(2026, 12, 4),
          title: 'Call clinic',
          loadType: 'cognitive',
          priority: 'must',
          estimatedSpoons: 2,
          actualSpoons: 3,
          isCompleted: true,
          heatWarningActive: true,
        ),
        PacingTask(
          id: 3,
          date: DateTime(2026, 12, 4),
          title: 'Laundry',
          loadType: 'physical',
          priority: 'defer',
          estimatedSpoons: 2,
          actualSpoons: null,
          isCompleted: false,
          heatWarningActive: false,
        ),
      ];
      expect(PacingLogic.plannedSpoons(tasks), 8);
      expect(PacingLogic.isOverBudget(8, 5), isTrue);
      expect(PacingLogic.isOverBudget(8, 12), isFalse);

      // Must Do & incomplete come before nice/defer & completed.
      final sorted = PacingLogic.sortByPriority(tasks);
      expect(sorted.map((t) => t.id).toList(), [1, 3, 2]);
      expect(
        PacingLogic.deferrableTasks(tasks).map((t) => t.id).toList(),
        [1, 3],
      );
    });

    test('calibrates actual spoons and builds support & share templates', () {
      expect(PacingLogic.calibrateActualSpoons(3, 'easier'), 2);
      expect(PacingLogic.calibrateActualSpoons(1, 'easier'), 1);
      expect(PacingLogic.calibrateActualSpoons(3, 'expected'), 3);
      expect(PacingLogic.calibrateActualSpoons(3, 'harder'), 4);

      final msg = PacingLogic.buildEnergyShareMessage(
        remainingSpoons: 4,
        budget: 12,
        heatWarning: true,
        lowSpoon: true,
      );
      expect(msg, contains('4/12 spoons left'));
      expect(msg, contains('Low-Spoon rest mode'));
      expect(msg, contains('MS heat fatigue'));

      final templates = PacingLogic.buildSupportTemplates(
        remainingSpoons: 3,
        budget: 12,
        heatWarning: false,
        lowSpoon: true,
        delegatableTaskTitle: 'Grocery pickup',
      );
      expect(templates, hasLength(4));
      expect(
        templates.any((t) => t.message.contains('"Grocery pickup"')),
        isTrue,
      );
    });
  });

  group('FatigueFactorsLogic', () {
    test('summarizes top COM-B helpers and barriers accurately', () {
      final checkIns = [
        SymptomCheckIn(
          id: 1,
          date: DateTime(2026, 12, 3),
          fatigue: 3,
          brainFog: 2,
          spasticityPain: 2,
          mobility: 2,
          mood: 3,
          triggersJson: '[]',
          helpersJson: '["Prioritizing tasks","Cooling / cool room"]',
          barriersJson: '["Heat / temperature"]',
          notes: '',
        ),
        SymptomCheckIn(
          id: 2,
          date: DateTime(2026, 12, 4),
          fatigue: 4,
          brainFog: 3,
          spasticityPain: 2,
          mobility: 2,
          mood: 3,
          triggersJson: '[]',
          helpersJson: '["Prioritizing tasks"]',
          barriersJson: '["Heat / temperature","Poor sleep"]',
          notes: '',
        ),
      ];
      final summary = FatigueFactorsLogic.summarizeCheckIns(checkIns);
      expect(summary.totalTaggedCheckIns, 2);
      expect(summary.topHelpers.first.key, 'Prioritizing tasks');
      expect(summary.topHelpers.first.value, 2);
      expect(summary.topBarriers.first.key, 'Heat / temperature');
      expect(summary.topBarriers.first.value, 2);
    });
  });

  group('MfisLogic', () {
    test('computes total and subscales accurately', () {
      // Order: cognitive, psychosocial, physical, physical, cognitive
      final res = MfisLogic.computeScores([2, 3, 4, 2, 1]);
      expect(res.physical, 6);
      expect(res.cognitive, 3);
      expect(res.psychosocial, 3);
      expect(res.total, 12);
      expect(MfisLogic.impactLabel(res.total), 'High Fatigue Impact');
      expect(MfisLogic.impactLabel(4), 'Low Fatigue Impact');
      expect(MfisLogic.impactLabel(8), 'Moderate Fatigue Impact');
    });
  });
}
