import 'dart:convert';

import '../../core/database/app_database.dart';

class FatigueFactorSummary {
  const FatigueFactorSummary({
    required this.topHelpers,
    required this.topBarriers,
    required this.totalTaggedCheckIns,
  });

  final List<MapEntry<String, int>> topHelpers;
  final List<MapEntry<String, int>> topBarriers;
  final int totalTaggedCheckIns;
}

/// COM-B (Capability, Opportunity, Motivation) fatigue facilitators & barriers
/// informed by Silverman et al. (2024, PMC11667032).
class FatigueFactorsLogic {
  static const List<String> fatigueHelpers = [
    'Prioritizing tasks',
    'Planned rest breaks',
    'Companion / family help',
    'Cooling / cool room',
    'Positive mindset / boundaries',
    'Enabling aid / shortcut',
  ];

  static const List<String> fatigueBarriers = [
    'Heat / temperature',
    'Comorbid health / pain',
    'Over-scheduled',
    'Poor sleep',
    'Cost / access barrier',
    'Stress / overload',
  ];

  static List<String> decodeTagList(String rawJson) {
    try {
      final decoded = jsonDecode(rawJson);
      if (decoded is List) {
        return decoded
            .map((e) => e.toString().trim())
            .where((e) => e.isNotEmpty)
            .toList();
      }
    } catch (_) {}
    return const [];
  }

  /// Counts and ranks reported fatigue helpers and barriers across check-ins.
  static FatigueFactorSummary summarizeCheckIns(List<SymptomCheckIn> checkIns) {
    final helperCounts = <String, int>{};
    final barrierCounts = <String, int>{};
    var taggedCount = 0;

    for (final c in checkIns) {
      final helpers = decodeTagList(c.helpersJson);
      final barriers = decodeTagList(c.barriersJson);
      if (helpers.isNotEmpty || barriers.isNotEmpty) {
        taggedCount++;
      }
      for (final h in helpers) {
        helperCounts[h] = (helperCounts[h] ?? 0) + 1;
      }
      for (final b in barriers) {
        barrierCounts[b] = (barrierCounts[b] ?? 0) + 1;
      }
    }

    int byCountDesc(MapEntry<String, int> a, MapEntry<String, int> b) =>
        b.value.compareTo(a.value);

    final sortedHelpers = helperCounts.entries.toList()..sort(byCountDesc);
    final sortedBarriers = barrierCounts.entries.toList()..sort(byCountDesc);

    return FatigueFactorSummary(
      topHelpers: sortedHelpers,
      topBarriers: sortedBarriers,
      totalTaggedCheckIns: taggedCount,
    );
  }
}
