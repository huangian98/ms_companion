import 'package:flutter/material.dart';

/// Calm, accessible theme + High-Contrast Low-Spoon / Flare Mode theme.
class AppTheme {
  static const _primaryTeal = Color(0xFF0F766E);
  static const _warmCoral = Color(0xFFD97706);

  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: _primaryTeal,
      secondary: _warmCoral,
      brightness: Brightness.light,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: const Color(0xFFF6F9F8),
      cardTheme: CardThemeData(
        elevation: 0,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.5)),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  /// High-contrast, oversized-target, low-glare theme for fatigue / vision flares.
  static ThemeData lowSpoonHighContrast() {
    const bg = Color(0xFF0B0F14);
    const surface = Color(0xFF161D26);
    const accent = Color(0xFF5EEAD4);
    const scheme = ColorScheme.dark(
      primary: accent,
      onPrimary: Colors.black,
      secondary: Color(0xFFFBBF24),
      onSecondary: Colors.black,
      surface: surface,
      onSurface: Colors.white,
      error: Color(0xFFFCA5A5),
      onError: Colors.black,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: bg,
      textTheme: const TextTheme(
        headlineMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
        titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white),
        titleMedium: TextStyle(fontSize: 19, fontWeight: FontWeight.w600, color: Colors.white),
        bodyLarge: TextStyle(fontSize: 18, height: 1.5, color: Colors.white),
        bodyMedium: TextStyle(fontSize: 16, height: 1.4, color: Color(0xFFE2E8F0)),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: accent, width: 1.5),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(64, 60),
          textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }
}
