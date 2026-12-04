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
      ],
      child: _AppBootstrap(lockOnStart: lockEnabled),
    ),
  );
}

class _AppBootstrap extends ConsumerStatefulWidget {
  const _AppBootstrap({required this.lockOnStart});

  final bool lockOnStart;

  @override
  ConsumerState<_AppBootstrap> createState() => _AppBootstrapState();
}

class _AppBootstrapState extends ConsumerState<_AppBootstrap> {
  @override
  void initState() {
    super.initState();
    if (widget.lockOnStart) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(isUnlockedProvider.notifier).lock();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return const MsCompanionApp();
  }
}
