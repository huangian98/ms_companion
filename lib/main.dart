import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'core/database/app_database.dart';
import 'core/notifications/notification_service.dart';
import 'core/providers.dart';
import 'core/security/health_file_storage.dart';
import 'core/security/security_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final files = await _cleanHealthFileCache();
  final security = SecurityService();
  final db = await security.openDatabase(
    open: AppDatabase.openEncrypted,
    acceptsKey: AppDatabase.acceptsEncryptionKey,
  );
  final lockEnabled = await security.isLockEnabled();

  if (Platform.isIOS && files != null) {
    final documents = await db.watchVaultDocuments().first;
    await files.cleanupKnownIosPickerCopies(documents.map((doc) => doc.title));
  }

  final notifications = NotificationService();
  await notifications.init();
  try {
    final medications = await db.getAllMedications();
    await notifications.refreshMedicationNotificationPrivacy({
      for (final item in medications)
        if (item.isActive && item.nextDueAt != null) item.id: item.nextDueAt!,
    });
  } catch (_) {
    // The platform may temporarily reject notification queries or scheduling.
    // Retry the cleanup at the next cold start without blocking the journal.
  }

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

Future<HealthFileStorage?> _cleanHealthFileCache() async {
  try {
    final files = await HealthFileStorage.open();
    await files.cleanupAfterRestart();
    return files;
  } catch (_) {
    // The cache can be temporarily unavailable. Retry on next launch.
    return null;
  }
}

class _AppBootstrap extends ConsumerStatefulWidget {
  const _AppBootstrap();

  @override
  ConsumerState<_AppBootstrap> createState() => _AppBootstrapState();
}

class _AppBootstrapState extends ConsumerState<_AppBootstrap>
    with WidgetsBindingObserver {
  bool _privacyShield = false;
  late bool _lockEnabled = ref.read(initialLockEnabledProvider);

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
      if (_lockEnabled && mounted && !_privacyShield) {
        setState(() => _privacyShield = true);
      }
      ref.read(securityServiceProvider).isLockEnabled().then((enabled) {
        if (!mounted) return;
        _lockEnabled = enabled;
        if (enabled) {
          ref.read(isUnlockedProvider.notifier).lock();
        } else if (_privacyShield) {
          setState(() => _privacyShield = false);
        }
      });
    } else if (state == AppLifecycleState.resumed) {
      ref.read(localDayProvider.notifier).refresh();
      if (_privacyShield && mounted) {
        setState(() => _privacyShield = false);
      }
      ref.read(securityServiceProvider).isLockEnabled().then((enabled) {
        if (mounted) _lockEnabled = enabled;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Stack(
        children: [
          const MsCompanionApp(),
          if (_privacyShield)
            const Positioned.fill(
              child: MaterialApp(
                debugShowCheckedModeBanner: false,
                home: Scaffold(
                  body: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.shield_outlined, size: 56),
                        SizedBox(height: 12),
                        Text('MS Companion Protected'),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
