import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'core/database/app_database.dart';
import 'core/notifications/notification_service.dart';
import 'core/providers.dart';
import 'core/security/security_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final security = SecurityService();
  final dbKey = await security.getOrCreateDatabaseKey();
  final db = await AppDatabase.openEncrypted(dbKey);
  final lockEnabled = await security.isLockEnabled();

  final notifications = NotificationService();
  await notifications.init();

  runApp(
    ProviderScope(
      overrides: [
        databaseProvider.overrideWithValue(db),
        securityServiceProvider.overrideWithValue(security),
        notificationServiceProvider.overrideWithValue(notifications),
        initialLockEnabledProvider.overrideWithValue(lockEnabled),
      ],
      child: const _AppBootstrap(),
    ),
  );
}

class _AppBootstrap extends ConsumerStatefulWidget {
  const _AppBootstrap();

  @override
  ConsumerState<_AppBootstrap> createState() => _AppBootstrapState();
}

class _AppBootstrapState extends ConsumerState<_AppBootstrap>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      ref.read(securityServiceProvider).isLockEnabled().then((enabled) {
        if (enabled && mounted) {
          ref.read(isUnlockedProvider.notifier).lock();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return const MsCompanionApp();
  }
}
