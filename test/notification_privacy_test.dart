import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms_companion/core/notifications/notification_service.dart';
import 'package:timezone/timezone.dart' as tz;

class _RecordingNotifications extends Fake
    implements FlutterLocalNotificationsPlugin {
  final cancelled = <int>[];
  final scheduled = <({int id, String? title, String? body})>[];
  final shown = <({String? title, String? body})>[];

  @override
  Future<bool?> initialize({
    required InitializationSettings settings,
    DidReceiveNotificationResponseCallback? onDidReceiveNotificationResponse,
    DidReceiveBackgroundNotificationResponseCallback?
    onDidReceiveBackgroundNotificationResponse,
  }) async => true;

  @override
  Future<List<PendingNotificationRequest>>
  pendingNotificationRequests() async => const [
    PendingNotificationRequest(
      1,
      'Medication Due: private label',
      'dose',
      null,
    ),
    PendingNotificationRequest(2, 'Medication Due: removed med', 'dose', null),
    PendingNotificationRequest(4, 'Medication reminder', 'generic', null),
    PendingNotificationRequest(5, 'Other reminder', 'generic', null),
  ];

  @override
  Future<List<ActiveNotification>> getActiveNotifications() async => const [
    ActiveNotification(id: 3, title: 'Refill Needed: private label'),
    ActiveNotification(id: 4, title: 'Medication Due: previous details'),
    ActiveNotification(id: 9001, title: 'Heat Warning'),
  ];

  @override
  Future<void> cancel({required int id, String? tag}) async =>
      cancelled.add(id);

  @override
  Future<void> zonedSchedule({
    required int id,
    required tz.TZDateTime scheduledDate,
    required NotificationDetails notificationDetails,
    required AndroidScheduleMode androidScheduleMode,
    String? title,
    String? body,
    DateTimeComponents? matchDateTimeComponents,
    String? payload,
  }) async {
    if (notificationDetails.android?.visibility !=
        NotificationVisibility.private) {
      fail('Medication reminders must have private Android visibility.');
    }
    scheduled.add((id: id, title: title, body: body));
  }

  @override
  Future<void> show({
    required int id,
    String? title,
    String? body,
    NotificationDetails? notificationDetails,
    String? payload,
  }) async => shown.add((title: title, body: body));
}

void main() {
  test(
    'legacy medication details are removed without dropping future doses',
    () async {
      final plugin = _RecordingNotifications();
      final service = NotificationService(plugin: plugin);
      await service.init();
      final due = DateTime.now().add(const Duration(days: 1));

      await service.refreshMedicationNotificationPrivacy({
        1: due,
        4: due,
        5: due,
        6: due,
        7: DateTime.now().subtract(const Duration(days: 1)),
      });
      await service.showRefillAlert(medId: 1);

      expect(plugin.cancelled, [3, 4, 1, 2]);
      expect(plugin.scheduled.map((alert) => alert.id), [1, 4, 6]);
      expect(
        plugin.scheduled.every(
          (alert) =>
              alert.title == 'Medication reminder' &&
              alert.body ==
                  'Open MS Companion to check your medication schedule.',
        ),
        isTrue,
      );
      expect(plugin.shown.single.title, 'Medication refill reminder');
      expect(
        plugin.shown.single.body,
        'Open MS Companion to check your medication supply.',
      );
    },
  );
}
