import 'package:flutter/material.dart';

class AppColors {
  const AppColors._();

  static const Color primary = Color(0xFF2563EB);
  static const Color primaryDark = Color(0xFF1D4ED8);
  static const Color violet = Color(0xFF7C3AED);
  static const Color violetDark = Color(0xFF6D28D9);
  static const Color cyan = Color(0xFF0891B2);
  static const Color cyanDark = Color(0xFF0E7490);
  static const Color emerald = Color(0xFF059669);
  static const Color emeraldDark = Color(0xFF047857);
  static const Color amber = Color(0xFFF59E0B);
  static const Color orange = Color(0xFFD97706);
  static const Color orangeDark = Color(0xFFB45309);
  static const Color red = Color(0xFFDC2626);
  static const Color redDark = Color(0xFFB91C1C);
  static const Color green = Color(0xFF16A34A);
  static const Color greenDark = Color(0xFF15803D);

  static const Color slate950 = Color(0xFF050A14);
  static const Color slate900 = Color(0xFF0B1120);
  static const Color slate850 = Color(0xFF0F172A);
  static const Color slate800 = Color(0xFF1E293B);
  static const Color slate600 = Color(0xFF475569);
  static const Color slate500 = Color(0xFF64748B);
  static const Color slate400 = Color(0xFF94A3B8);
  static const Color slate200 = Color(0xFFE2E8F0);
  static const Color slate50 = Color(0xFFF8FAFC);
  static const Color lightPage = Color(0xFFDDE5F0);

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topRight,
    end: Alignment.bottomLeft,
    colors: <Color>[primary, primaryDark],
  );

  static const LinearGradient promoGradient = LinearGradient(
    begin: Alignment.topRight,
    end: Alignment.bottomLeft,
    colors: <Color>[primaryDark, violet, Color(0xFF9333EA)],
  );

  static Color alpha(Color color, double value) {
    return color.withValues(alpha: value);
  }
}

class AppPalette {
  const AppPalette({required this.isDark});

  final bool isDark;

  Color get pageBg => isDark ? AppColors.slate950 : AppColors.lightPage;
  Color get surface => isDark ? AppColors.slate900 : AppColors.slate50;
  Color get text => isDark ? Colors.white : AppColors.slate850;
  Color get body => isDark ? AppColors.slate400 : AppColors.slate500;
  Color get muted => isDark ? AppColors.slate500 : AppColors.slate400;
  Color get card => isDark ? AppColors.slate800 : Colors.white;
  Color get cardAlt => isDark ? AppColors.slate850 : Colors.white;
  Color get border => isDark
      ? AppColors.alpha(Colors.white, 0.07)
      : AppColors.alpha(AppColors.slate850, 0.08);
  Color get iconBg =>
      isDark ? AppColors.alpha(Colors.white, 0.06) : Colors.white;
  Color get iconBorder => isDark
      ? AppColors.alpha(Colors.white, 0.08)
      : AppColors.alpha(AppColors.slate850, 0.08);
  Color get icon => isDark ? AppColors.slate400 : AppColors.slate500;
  Color get searchBg =>
      isDark ? AppColors.alpha(Colors.white, 0.05) : Colors.white;
  Color get divider => isDark
      ? AppColors.alpha(Colors.white, 0.06)
      : AppColors.alpha(AppColors.slate850, 0.07);
  Color get chipBg =>
      isDark ? AppColors.alpha(Colors.white, 0.06) : Colors.white;
  Color get chipText => isDark ? AppColors.slate400 : AppColors.slate600;
  Color get navBg => isDark
      ? AppColors.alpha(AppColors.slate900, 0.95)
      : AppColors.alpha(AppColors.slate50, 0.97);
  Color get navInactive => isDark ? AppColors.slate600 : AppColors.slate400;
  Color get reviewText => isDark ? const Color(0xFFCBD5E1) : AppColors.slate600;
  Color get stickyBg => isDark
      ? AppColors.alpha(AppColors.slate900, 0.98)
      : AppColors.alpha(AppColors.slate50, 0.98);
  Color get success => isDark ? const Color(0xFF22C55E) : AppColors.greenDark;

  LinearGradient get heroGradient {
    if (isDark) {
      return const LinearGradient(
        begin: Alignment.topRight,
        end: Alignment.bottomLeft,
        colors: <Color>[
          Color(0xFF0C1A3A),
          Color(0xFF0F1D42),
          Color(0xFF130B2E),
          Color(0xFF0A1628),
        ],
      );
    }

    return const LinearGradient(
      begin: Alignment.topRight,
      end: Alignment.bottomLeft,
      colors: <Color>[
        Color(0xFFEFF6FF),
        Color(0xFFDBEAFE),
        Color(0xFFEDE9FE),
      ],
    );
  }
}
