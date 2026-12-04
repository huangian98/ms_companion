import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/providers.dart';
import 'core/router/app_router.dart';
import 'core/security/lock_screen.dart';
import 'core/theme/app_theme.dart';

class MsCompanionApp extends ConsumerWidget {
  const MsCompanionApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lowSpoon = ref.watch(lowSpoonModeProvider);
    final isUnlocked = ref.watch(isUnlockedProvider);

    final theme = lowSpoon ? AppTheme.lowSpoonHighContrast() : AppTheme.light();

    if (!isUnlocked) {
      return MaterialApp(
        title: 'MS Companion',
        debugShowCheckedModeBanner: false,
        theme: theme,
        home: const LockScreen(),
      );
    }

    return MaterialApp.router(
      title: 'MS Companion',
      debugShowCheckedModeBanner: false,
      theme: theme,
      routerConfig: appRouter,
    );
  }
}
