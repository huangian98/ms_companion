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

    final themeMode = lowSpoon ? ThemeMode.dark : ThemeMode.light;

    if (!isUnlocked) {
      return MaterialApp(
        title: 'MS Companion',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        darkTheme: AppTheme.lowSpoonHighContrast(),
        themeMode: themeMode,
        themeAnimationDuration: Duration.zero,
        home: const LockScreen(),
      );
    }

    return MaterialApp.router(
      title: 'MS Companion',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.lowSpoonHighContrast(),
      themeMode: themeMode,
      themeAnimationDuration: Duration.zero,
      routerConfig: appRouter,
    );
  }
}
