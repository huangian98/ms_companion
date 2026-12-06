import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

/// Handles local reminders for medications, appointments, and heat warnings.
class NotificationService {
  NotificationService({FlutterLocalNotificationsPlugin? plugin})
    : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;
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
    String description, {
    NotificationVisibility? visibility,
  }) {
    return NotificationDetails(
      android: AndroidNotificationDetails(
        channelId,
        channelName,
        channelDescription: description,
        importance: Importance.high,
        priority: Priority.high,
        visibility: visibility,
      ),
      iOS: const DarwinNotificationDetails(),
    );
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
      notificationDetails: _buildDetails(
        'heat_alerts',
        'Heat Warnings',
        "Alerts for Uhthoff's phenomenon heat thresholds",
      ),
    );
  }

  Future<void> scheduleMedicationReminder({
    required int id,
    required DateTime scheduledAt,
  }) async {
    if (!_initialized) return;
    final target = tz.TZDateTime.from(scheduledAt, tz.local);
    if (!target.isAfter(tz.TZDateTime.now(tz.local))) return;

    await _plugin.zonedSchedule(
      id: id,
      title: 'Medication reminder',
      body: 'Open MS Companion to check your medication schedule.',
      scheduledDate: target,
      notificationDetails: _buildDetails(
        'med_reminders',
        'Medication Reminders',
        'Reminders for MS medications and infusions',
        visibility: NotificationVisibility.private,
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }

  Future<void> showRefillAlert({required int medId}) async {
    if (!_initialized) return;
    await _plugin.show(
      id: 20000 + medId,
      title: 'Medication refill reminder',
      body: 'Open MS Companion to check your medication supply.',
      notificationDetails: _buildDetails(
        'refill_alerts',
        'Medication Refill Alerts',
        'Alerts when medication supply is running low',
        visibility: NotificationVisibility.private,
      ),
    );
  }

  /// Replaces legacy payloads and restores missing future dose reminders.
  Future<void> refreshMedicationNotificationPrivacy(
    Map<int, DateTime> nextDoses,
  ) async {
    if (!_initialized) return;
    final pending = await _plugin.pendingNotificationRequests();
    final delivered = await _getDeliveredNotifications();
    final cleared = <int>{};
    for (final alert in delivered) {
      final id = alert.id;
      if (id != null && _hadMedicationDetails(alert.title)) {
        await _plugin.cancel(id: id, tag: alert.tag);
        cleared.add(id);
      }
    }
    final stillScheduled = <int>{};
    // Erase every legacy payload before requesting any replacement.
    for (final alert in pending) {
      if (cleared.contains(alert.id)) continue;
      if (_hadMedicationDetails(alert.title)) {
        await _plugin.cancel(id: alert.id);
      } else {
        stillScheduled.add(alert.id);
      }
    }
    for (final dose in nextDoses.entries) {
      if (stillScheduled.contains(dose.key)) continue;
      try {
        await scheduleMedicationReminder(id: dose.key, scheduledAt: dose.value);
      } on PlatformException {
        // A failed replacement is retried after the next cold start.
      }
    }
  }

  Future<List<ActiveNotification>> _getDeliveredNotifications() async {
    try {
      return await _plugin.getActiveNotifications();
    } on PlatformException {
      return [];
    } on UnsupportedError {
      return [];
    }
  }

  static bool _hadMedicationDetails(String? title) =>
      title?.startsWith('Medication Due: ') == true ||
      title?.startsWith('Refill Needed: ') == true;

  Future<void> cancelReminder(int id) async {
    if (!_initialized) return;
    await _plugin.cancel(id: id);
  }
}
