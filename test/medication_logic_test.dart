import 'package:flutter_test/flutter_test.dart';
import 'package:ms_companion/core/database/app_database.dart';
import 'package:ms_companion/features/medications/medication_logic.dart';

void main() {
  group('MedicationLogic', () {
    test('recommends first zone when no logs exist', () {
      expect(
        MedicationLogic.recommendNextInjectionSite([]),
        injectionSiteZones.first,
      );
    });

    test('recommends unused zone next, then least recently used', () {
      final now = DateTime(2026, 12, 1);
      final logs = <MedicationLog>[
        for (var i = 0; i < injectionSiteZones.length; i++)
          MedicationLog(
            id: i + 1,
            medicationId: 1,
            loggedAt: now.subtract(Duration(days: i)),
            status: 'taken',
            injectionSite: injectionSiteZones[i],
            notes: '',
          ),
      ];
      // Logs are descending by date: index 0 is most recent, last is oldest.
      expect(
        MedicationLogic.recommendNextInjectionSite(logs),
        injectionSiteZones.last,
      );
    });

    test('computes next due date for interval_days and returns null for prn', () {
      final base = DateTime(2026, 12, 1, 9, 0);
      final next = MedicationLogic.computeNextDue(
        scheduleType: 'interval_days',
        intervalDays: 14,
        reminderTime: '08:30',
        from: base,
      );
      expect(next, DateTime(2026, 12, 15, 8, 30));

      final prn = MedicationLogic.computeNextDue(
        scheduleType: 'prn',
        intervalDays: 1,
        reminderTime: '08:00',
        from: base,
      );
      expect(prn, isNull);
    });

    test('computes next due for multiple_daily same-day and next-day rollover',
        () {
      final morning = DateTime(2026, 12, 1, 10, 0);
      final sameDayNext = MedicationLogic.computeNextDue(
        scheduleType: 'multiple_daily',
        intervalDays: 1,
        reminderTime: '08:00,14:00,20:00',
        from: morning,
      );
      expect(sameDayNext, DateTime(2026, 12, 1, 14, 0));

      final night = DateTime(2026, 12, 1, 21, 0);
      final tomorrowFirst = MedicationLogic.computeNextDue(
        scheduleType: 'multiple_daily',
        intervalDays: 1,
        reminderTime: '08:00,14:00,20:00',
        from: night,
      );
      expect(tomorrowFirst, DateTime(2026, 12, 2, 8, 0));
    });

    test('calculates adherence percentage ignoring snoozed', () {
      final now = DateTime(2026, 12, 1);
      final logs = [
        MedicationLog(
            id: 1,
            medicationId: 1,
            loggedAt: now,
            status: 'taken',
            notes: ''),
        MedicationLog(
            id: 2,
            medicationId: 1,
            loggedAt: now,
            status: 'taken',
            notes: ''),
        MedicationLog(
            id: 3,
            medicationId: 1,
            loggedAt: now,
            status: 'skipped',
            notes: ''),
        MedicationLog(
            id: 4,
            medicationId: 1,
            loggedAt: now,
            status: 'snoozed',
            notes: ''),
      ];
      expect(MedicationLogic.calculateAdherencePercent(logs), closeTo(66.66, 0.1));
    });

    test('decrements remaining supply and triggers refill alert at threshold',
        () {
      expect(MedicationLogic.decrementRemaining(null), isNull);
      expect(MedicationLogic.decrementRemaining(5), 4);
      expect(MedicationLogic.decrementRemaining(0), 0);

      expect(MedicationLogic.shouldNotifyRefill(6, 5), isFalse);
      expect(MedicationLogic.shouldNotifyRefill(5, 5), isTrue);
      expect(MedicationLogic.shouldNotifyRefill(2, 5), isTrue);
      expect(MedicationLogic.shouldNotifyRefill(null, 5), isFalse);
    });
  });
}
