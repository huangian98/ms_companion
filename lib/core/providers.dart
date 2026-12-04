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
