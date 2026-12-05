import '../../core/database/app_database.dart';

enum CircadianWindow {
  morning('Morning', '5am–12pm'),
  afternoon('Afternoon', '12pm–5pm'),
  evening('Evening', '5pm–10pm'),
  night('Night', '10pm–5am');

  const CircadianWindow(this.label, this.timeRange);

  final String label;
  final String timeRange;

  static CircadianWindow fromHour(int hour) {
    if (hour >= 5 && hour < 12) return CircadianWindow.morning;
    if (hour >= 12 && hour < 17) return CircadianWindow.afternoon;
    if (hour >= 17 && hour < 22) return CircadianWindow.evening;
    return CircadianWindow.night;
  }
}

class CircadianBucket {
  const CircadianBucket({
    required this.window,
    required this.count,
    required this.avgFatigue,
    required this.avgBrainFog,
  });

  final CircadianWindow window;
  final int count;
  final double avgFatigue;
  final double avgBrainFog;
}

class CircadianFatigueSummary {
  const CircadianFatigueSummary({
    required this.buckets,
    required this.peakWindow,
    required this.afternoonDipDetected,
    required this.insight,
  });

  final List<CircadianBucket> buckets;
  final CircadianWindow? peakWindow;
  final bool afternoonDipDetected;
  final String insight;
}

/// Groups symptom check-ins across morning/afternoon/evening/night windows
/// to spot MS circadian fatigue dips (e.g. afternoon heat/fatigue spikes).
class CircadianFatigueLogic {
  static CircadianFatigueSummary summarize(List<SymptomCheckIn> checkIns) {
    final grouped = {
      for (final w in CircadianWindow.values) w: <SymptomCheckIn>[],
    };

    for (final item in checkIns) {
      grouped[CircadianWindow.fromHour(item.date.hour)]!.add(item);
    }

    final buckets = CircadianWindow.values.map((w) {
      final list = grouped[w]!;
      if (list.isEmpty) {
        return CircadianBucket(
          window: w,
          count: 0,
          avgFatigue: 0,
          avgBrainFog: 0,
        );
      }
      final avgF =
          list.fold<int>(0, (s, c) => s + c.fatigue) / list.length;
      final avgFog =
          list.fold<int>(0, (s, c) => s + c.brainFog) / list.length;
      return CircadianBucket(
        window: w,
        count: list.length,
        avgFatigue: avgF,
        avgBrainFog: avgFog,
      );
    }).toList();

    final nonEmpty = buckets.where((b) => b.count > 0).toList();
    if (nonEmpty.isEmpty) {
      return CircadianFatigueSummary(
        buckets: buckets,
        peakWindow: null,
        afternoonDipDetected: false,
        insight:
            'Log a few 1-tap check-ins at different times of day to spot morning vs. afternoon fatigue patterns.',
      );
    }

    nonEmpty.sort((a, b) => b.avgFatigue.compareTo(a.avgFatigue));
    final peak = nonEmpty.first;
    final morning = buckets.firstWhere(
      (b) => b.window == CircadianWindow.morning,
    );
    final afternoon = buckets.firstWhere(
      (b) => b.window == CircadianWindow.afternoon,
    );

    final afternoonDip = afternoon.count > 0 &&
        ((morning.count > 0 &&
                afternoon.avgFatigue - morning.avgFatigue >= 0.5) ||
            (peak.window == CircadianWindow.afternoon &&
                afternoon.avgFatigue >= 3.0));

    final String insight;
    if (afternoonDip) {
      insight =
          'Afternoon Dip noticed (avg ${afternoon.avgFatigue.toStringAsFixed(1)}/5). Try scheduling high-focus Must-Do tasks earlier and cooling or resting mid-afternoon.';
    } else {
      insight =
          'Highest fatigue logged in ${peak.window.label} (${peak.avgFatigue.toStringAsFixed(1)}/5 across ${peak.count} check-in${peak.count == 1 ? '' : 's'}). Plan gentle recovery buffers around then.';
    }

    return CircadianFatigueSummary(
      buckets: buckets,
      peakWindow: peak.window,
      afternoonDipDetected: afternoonDip,
      insight: insight,
    );
  }
}
