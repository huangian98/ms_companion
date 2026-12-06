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

  NotificationDetails _buildDetails(
    String channelId,
    String channelName,
    String description,
  ) {
    return NotificationDetails(
      android: AndroidNotificationDetails(
        channelId,
        channelName,
        channelDescription: description,
        importance: Importance.high,
        priority: Priority.high,
      ),
      iOS: const DarwinNotificationDetails(),
    );
  }

  Future<void> _showHeatNotification({
    required int id,
    required String title,
    required String body,
  }) async {
    if (!_initialized) return;
    await _plugin.show(
      id: id,
      title: title,
      body: body,
      notificationDetails: _buildDetails(
        'heat_alerts',
        'Heat Warnings',
        "Alerts for Uhthoff's phenomenon heat thresholds",
      ),
    );
  }

  Future<void> showHeatAlert({
    required String title,
    required String body,
  }) {
    return _showHeatNotification(id: 9001, title: title, body: body);
  }

  Future<void> showAdvanceHeatAlert({
    required String title,
    required String body,
  }) {
    return _showHeatNotification(id: 9002, title: title, body: body);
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
      notificationDetails: _buildDetails(
        'med_reminders',
        'Medication Reminders',
        'Reminders for MS medications and infusions',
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
      notificationDetails: _buildDetails(
        'refill_alerts',
        'Medication Refill Alerts',
        'Alerts when medication supply is running low',
      ),
    );
  }

  Future<void> cancelReminder(int id) async {
    if (!_initialized) return;
    await _plugin.cancel(id: id);
  }
}
