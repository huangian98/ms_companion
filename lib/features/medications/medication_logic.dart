import '../../core/database/app_database.dart';

/// Standard MS self-injection body zones for site rotation.
const List<String> injectionSiteZones = [
  'Left Thigh',
  'Right Thigh',
  'Left Abdomen',
  'Right Abdomen',
  'Left Upper Arm',
  'Right Upper Arm',
  'Left Hip / Glute',
  'Right Hip / Glute',
];

class MedicationLogic {
  /// Recommends the next injection site by picking the zone not used most recently.
  static String recommendNextInjectionSite(List<MedicationLog> logsDescending) {
    final usedSites = logsDescending
        .where((l) => l.status == 'taken' && l.injectionSite != null)
        .map((l) => l.injectionSite!)
        .toList();

    if (usedSites.isEmpty) {
      return injectionSiteZones.first;
    }

    // Find the first zone never used, or the one used longest ago.
    for (final zone in injectionSiteZones) {
      if (!usedSites.contains(zone)) {
        return zone;
      }
    }

    // All zones used at least once: pick the one whose most recent index is largest.
    String oldestZone = injectionSiteZones.first;
    int oldestIndex = -1;
    for (final zone in injectionSiteZones) {
      final idx = usedSites.indexOf(zone);
      if (idx > oldestIndex) {
        oldestIndex = idx;
        oldestZone = zone;
      }
    }
    return oldestZone;
  }

  /// Parses comma-separated HH:mm times (e.g. '08:00,20:00') into sorted (hour, minute) records.
  static List<({int hour, int minute})> parseReminderTimes(
      String reminderTime) {
    final parsed = <({int hour, int minute})>[];
    for (final raw in reminderTime.split(',')) {
      final trimmed = raw.trim();
      if (trimmed.isEmpty) continue;
      final parts = trimmed.split(':');
      final hour = int.tryParse(parts[0]) ?? 8;
      final minute = parts.length > 1 ? int.tryParse(parts[1]) ?? 0 : 0;
      parsed.add((hour: hour.clamp(0, 23), minute: minute.clamp(0, 59)));
    }
    if (parsed.isEmpty) {
      parsed.add((hour: 8, minute: 0));
    }
    parsed.sort((a, b) {
      final cmp = a.hour.compareTo(b.hour);
      return cmp != 0 ? cmp : a.minute.compareTo(b.minute);
    });
    return parsed;
  }

  /// Human-readable schedule summary for medication cards.
  static String formatScheduleLabel(String scheduleType, String reminderTime) {
    return switch (scheduleType) {
      'multiple_daily' =>
        'Multiple daily (${reminderTime.split(',').map((t) => t.trim()).join(', ')})',
      'interval_days' => 'Every N days',
      'prn' => 'As needed (PRN)',
      _ => scheduleType,
    };
  }

  /// Computes the next due DateTime after logging or creating a medication.
  static DateTime? computeNextDue({
    required String scheduleType,
    required int intervalDays,
    required String reminderTime,
    DateTime? from,
  }) {
    if (scheduleType == 'prn') return null;

    final base = from ?? DateTime.now();

    if (scheduleType == 'multiple_daily') {
      final times = parseReminderTimes(reminderTime);
      for (final t in times) {
        final candidate =
            DateTime(base.year, base.month, base.day, t.hour, t.minute);
        if (candidate.isAfter(base)) {
          return candidate;
        }
      }
      final tomorrow = base.add(const Duration(days: 1));
      final first = times.first;
      return DateTime(
        tomorrow.year,
        tomorrow.month,
        tomorrow.day,
        first.hour,
        first.minute,
      );
    }

    final first = parseReminderTimes(reminderTime).first;

    final int daysToAdd = switch (scheduleType) {
      'daily' => 1,
      'weekly' => 7,
      'monthly' => 30,
      'interval_days' => intervalDays < 1 ? 1 : intervalDays,
      _ => 1,
    };

    final targetDay = base.add(Duration(days: daysToAdd));
    return DateTime(
      targetDay.year,
      targetDay.month,
      targetDay.day,
      first.hour,
      first.minute,
    );
  }

  /// Calculates adherence percentage (0-100) from taken vs (taken + skipped) logs.
  static double calculateAdherencePercent(List<MedicationLog> logs) {
    final relevant =
        logs.where((l) => l.status == 'taken' || l.status == 'skipped').toList();
    if (relevant.isEmpty) return 100.0;
    final taken = relevant.where((l) => l.status == 'taken').length;
    return (taken / relevant.length) * 100.0;
  }

  /// Decrements remaining medication amount by 1 (clamped at 0).
  static int? decrementRemaining(int? remainingAmount) {
    if (remainingAmount == null) return null;
    return remainingAmount > 0 ? remainingAmount - 1 : 0;
  }

  /// Returns true when remaining supply is at or below the refill threshold.
  static bool shouldNotifyRefill(int? remainingAmount, int? refillThreshold) {
    if (remainingAmount == null || refillThreshold == null) return false;
    return remainingAmount <= refillThreshold;
  }
}
