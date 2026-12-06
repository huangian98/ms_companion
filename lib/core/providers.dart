import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'database/app_database.dart';
import 'notifications/notification_service.dart';
import 'security/security_service.dart';

/// Overridden in main.dart with the opened encrypted database.
final databaseProvider = Provider<AppDatabase>((ref) {
  throw UnimplementedError('databaseProvider must be overridden in main()');
});

final securityServiceProvider = Provider<SecurityService>((ref) {
  return SecurityService();
});

final notificationServiceProvider = Provider<NotificationService>((ref) {
  return NotificationService();
});

/// Overridden in main.dart so locked state takes effect on the very first frame.
final initialLockEnabledProvider = Provider<bool>((ref) => false);

/// Toggles Low-Spoon / Flare Mode (high contrast, oversized tap targets, simplified UI).
class LowSpoonNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void toggle() => state = !state;
  void set(bool value) => state = value;
}

final lowSpoonModeProvider = NotifierProvider<LowSpoonNotifier, bool>(
  LowSpoonNotifier.new,
);

/// Tracks whether the app is currently unlocked in this session.
class UnlockedNotifier extends Notifier<bool> {
  @override
  bool build() => !ref.watch(initialLockEnabledProvider);

  void lock() => state = false;
  void unlock() => state = true;
}

final isUnlockedProvider = NotifierProvider<UnlockedNotifier, bool>(
  UnlockedNotifier.new,
);

final profileStreamProvider = StreamProvider<HealthProfile>((ref) {
  return ref.watch(databaseProvider).watchProfile();
});

/// The current calendar day on this device, refreshed at midnight and on resume.
final localDayProvider = NotifierProvider<LocalDayNotifier, DateTime>(
  LocalDayNotifier.new,
);

class LocalDayNotifier extends Notifier<DateTime> {
  LocalDayNotifier({DateTime Function()? now}) : _now = now ?? DateTime.now;

  final DateTime Function() _now;
  Timer? _midnight;

  @override
  DateTime build() {
    ref.onDispose(() => _midnight?.cancel());
    return _scheduleMidnight();
  }

  void refresh() {
    final day = _scheduleMidnight();
    if (state != day) state = day;
  }

  DateTime _scheduleMidnight() {
    final now = _now();
    final tomorrow = DateTime(now.year, now.month, now.day + 1);
    _midnight?.cancel();
    _midnight = Timer(tomorrow.difference(now), refresh);
    return DateTime(now.year, now.month, now.day);
  }
}
