class SleepMetrics {
  const SleepMetrics({
    required this.timeInBedMinutes,
    required this.totalSleepMinutes,
    required this.sleepEfficiencyPercent,
  });

  final int timeInBedMinutes;
  final int totalSleepMinutes;
  final int sleepEfficiencyPercent;
}

/// Pure clinical & pacing helpers grounded in the Consensus Sleep Diary (CSD-M)
/// and Single-Item Sleep Quality Scale (SQS).
class MorningCheckInLogic {
  static const List<String> sleepQualityLabels = [
    'Very Poor',
    'Poor',
    'Fair',
    'Good',
    'Very Good',
  ];

  static const List<String> refreshedLabels = [
    'Exhausted',
    'Groggy',
    'Somewhat',
    'Rested',
    'Refreshed',
  ];

  static const List<String> energyLabels = [
    'Very Low',
    'Low',
    'Moderate',
    'Good',
    'Energized',
  ];

  static const List<String> readinessLabels = [
    'Need Rest',
    'Go Slow',
    'Steady',
    'Capable',
    'Ready',
  ];

  static const List<String> msSleepDisruptors = [
    'Nocturia',
    'Spasticity',
    'Pain / Tingling',
    'Overheating',
    'Racing Thoughts',
  ];

  /// Computes Total Time in Bed, Estimated Total Sleep Time, and Sleep Efficiency %.
  static SleepMetrics calculateSleepMetrics({
    required int bedtimeMinutes,
    required int wakeTimeMinutes,
    required int sleepOnsetMinutes,
    required int wasoMinutes,
  }) {
    final bed = bedtimeMinutes.clamp(0, 1439);
    final wake = wakeTimeMinutes.clamp(0, 1439);
    var inBed = wake - bed;
    if (inBed <= 0) {
      inBed += 1440;
    }
    final sol = sleepOnsetMinutes.clamp(0, inBed);
    final waso = wasoMinutes.clamp(0, inBed);
    final asleep = (inBed - sol - waso).clamp(0, inBed);
    final efficiency = inBed > 0 ? ((asleep * 100) / inBed).round().clamp(0, 100) : 0;
    return SleepMetrics(
      timeInBedMinutes: inBed,
      totalSleepMinutes: asleep,
      sleepEfficiencyPercent: efficiency,
    );
  }

  static String formatDuration(int minutes) {
    final safe = minutes < 0 ? 0 : minutes;
    final h = safe ~/ 60;
    final m = safe % 60;
    if (h == 0) return '${m}m';
    if (m == 0) return '${h}h';
    return '${h}h ${m}m';
  }

  static String formatClockMinutes(int minutesOfDay) {
    final wrapped = ((minutesOfDay % 1440) + 1440) % 1440;
    final hour24 = wrapped ~/ 60;
    final minute = wrapped % 60;
    final period = hour24 >= 12 ? 'PM' : 'AM';
    final hour12 = hour24 % 12 == 0 ? 12 : hour24 % 12;
    return '$hour12:${minute.toString().padLeft(2, '0')} $period';
  }

  /// True when low sleep quality, energy, or readiness favors gentler daily missions.
  static bool prefersGentleMissions({
    required int sleepQuality,
    required int energyLevel,
    required int readinessLevel,
  }) {
    return sleepQuality <= 2 || energyLevel <= 2 || readinessLevel <= 2;
  }

  /// Zero-guilt morning readiness & pacing reflection.
  static String buildReadinessSummary({
    required SleepMetrics sleep,
    required int sleepQuality,
    required int energyLevel,
    required int readinessLevel,
  }) {
    final duration = formatDuration(sleep.totalSleepMinutes);
    if (prefersGentleMissions(
      sleepQuality: sleepQuality,
      energyLevel: energyLevel,
      readinessLevel: readinessLevel,
    )) {
      return 'Est. $duration sleep (${sleep.sleepEfficiencyPercent}% efficiency). '
          'Gentle pacing day: lighter calming & hydration missions are prioritized for you.';
    }
    if (energyLevel >= 4 && readinessLevel >= 4) {
      return 'Est. $duration sleep (${sleep.sleepEfficiencyPercent}% efficiency). '
          'Strong morning readiness — pace steadily and keep cooling hydration breaks.';
    }
    return 'Est. $duration sleep (${sleep.sleepEfficiencyPercent}% efficiency). '
        'Balanced start — protect your spoons with planned short rests today.';
  }
}
