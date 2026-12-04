import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

/// Handles local reminders for medications, appointments, and heat warnings.
class NotificationService {
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;
    tz.initializeTimeZones();
    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosInit = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: androidInit,
        iOS: iosInit,
      ),
    );
    _initialized = true;
  }

  Future<void> showHeatAlert({
    required String title,
    required String body,
  }) async {
    if (!_initialized) return;
    await _plugin.show(
      id: 9001,
      title: title,
      body: body,
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'heat_alerts',
          'Heat Warnings',
          channelDescription: "Alerts for Uhthoff's phenomenon heat thresholds",
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(),
      ),
    );
  }

  Future<void> scheduleMedicationReminder({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledAt,
  }) async {
    if (!_initialized) return;
    final target = tz.TZDateTime.from(scheduledAt, tz.local);
    if (target.isBefore(tz.TZDateTime.now(tz.local))) return;

    await _plugin.zonedSchedule(
      id: id,
      title: title,
      body: body,
      scheduledDate: target,
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'med_reminders',
          'Medication Reminders',
          channelDescription: 'Reminders for MS medications and infusions',
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }

  Future<void> showRefillAlert({
    required int medId,
    required String medName,
    required int remaining,
  }) async {
    if (!_initialized) return;
    await _plugin.show(
      id: 20000 + medId,
      title: 'Refill Needed: $medName',
      body: 'Only $remaining dose(s) left. Time to get more.',
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'refill_alerts',
          'Medication Refill Alerts',
          channelDescription: 'Alerts when medication supply is running low',
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(),
      ),
    );
  }

  Future<void> cancelReminder(int id) async {
    if (!_initialized) return;
    await _plugin.cancel(id: id);
  }
}
