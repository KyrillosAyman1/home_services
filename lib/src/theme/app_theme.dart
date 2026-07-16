import 'package:flutter/material.dart';

abstract final class AppTheme {
  static const Color primary = Color(0xFF174C4F);
  static const Color primaryDark = Color(0xFF0B2F33);
  static const Color secondary = Color(0xFFFF725E);
  static const Color tertiary = Color(0xFFFFC857);
  static const Color ink = Color(0xFF111827);
  static const Color mutedInk = Color(0xFF65727F);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFF2F6F5);
  static const Color softBlue = Color(0xFF3A5A96);
  static const Color mint = Color(0xFF8ED7C6);
  static const Color blush = Color(0xFFFFE4DC);

  static ThemeData get light {
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: primary,
          brightness: Brightness.light,
        ).copyWith(
          primary: primary,
          secondary: secondary,
          tertiary: tertiary,
          surface: surface,
          onSurface: ink,
        );

    final baseText = Typography.material2021().black.apply(
      bodyColor: ink,
      displayColor: ink,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: background,
      textTheme: baseText.copyWith(
        headlineLarge: baseText.headlineLarge?.copyWith(
          fontSize: 34,
          fontWeight: FontWeight.w900,
          height: 1.08,
        ),
        titleLarge: baseText.titleLarge?.copyWith(
          fontSize: 21,
          fontWeight: FontWeight.w900,
        ),
        titleMedium: baseText.titleMedium?.copyWith(
          fontWeight: FontWeight.w800,
        ),
        bodyLarge: baseText.bodyLarge?.copyWith(
          fontSize: 16,
          height: 1.45,
          color: mutedInk,
        ),
        bodyMedium: baseText.bodyMedium?.copyWith(
          height: 1.45,
          color: mutedInk,
        ),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: background,
        foregroundColor: ink,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w800,
            letterSpacing: 0,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primary,
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          side: const BorderSide(color: Color(0x33245B57)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w800,
            letterSpacing: 0,
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 72,
        elevation: 0,
        backgroundColor: surface,
        indicatorColor: primary.withValues(alpha: 0.14),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            color: selected ? primary : mutedInk,
            fontSize: 12,
            fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
            letterSpacing: 0,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(color: selected ? primary : mutedInk, size: 24);
        }),
      ),
    );
  }

  static List<BoxShadow> softShadow([Color color = const Color(0xFF0B1F28)]) {
    return [
      BoxShadow(
        color: color.withValues(alpha: 0.1),
        blurRadius: 28,
        offset: const Offset(0, 14),
      ),
      BoxShadow(
        color: Colors.white.withValues(alpha: 0.85),
        blurRadius: 1,
        offset: const Offset(0, 1),
      ),
    ];
  }

  static List<BoxShadow> strongShadow([Color color = const Color(0xFF0B1F28)]) {
    return [
      BoxShadow(
        color: color.withValues(alpha: 0.18),
        blurRadius: 36,
        offset: const Offset(0, 18),
      ),
      BoxShadow(
        color: color.withValues(alpha: 0.08),
        blurRadius: 10,
        offset: const Offset(0, 4),
      ),
    ];
  }
}
