import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';

class AppTheme {
  const AppTheme._();

  static ThemeData build(AppPalette palette) {
    final Brightness brightness =
        palette.isDark ? Brightness.dark : Brightness.light;
    final ThemeData base =
        ThemeData(brightness: brightness, useMaterial3: true);

    return base.copyWith(
      scaffoldBackgroundColor: palette.surface,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: brightness,
      ),
      textTheme: base.textTheme.apply(fontFamily: AppTextStyles.fontFamily),
      splashColor: AppColors.alpha(AppColors.primary, 0.08),
      highlightColor: AppColors.alpha(AppColors.primary, 0.06),
      inputDecorationTheme:
          const InputDecorationTheme(border: InputBorder.none),
    );
  }
}
