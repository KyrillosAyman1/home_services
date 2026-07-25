import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTextStyles {
  const AppTextStyles._();

  static const String fontFamily = 'Arial';

  static TextStyle headline(AppPalette palette) {
    return TextStyle(
      color: palette.text,
      fontFamily: fontFamily,
      fontSize: 30,
      height: 1.12,
      fontWeight: FontWeight.w900,
    );
  }

  static TextStyle title(AppPalette palette) {
    return TextStyle(
      color: palette.text,
      fontFamily: fontFamily,
      fontSize: 17,
      fontWeight: FontWeight.w900,
    );
  }

  static TextStyle sectionTitle(AppPalette palette) {
    return TextStyle(
      color: palette.text,
      fontFamily: fontFamily,
      fontSize: 15,
      fontWeight: FontWeight.w900,
    );
  }

  static TextStyle body(AppPalette palette) {
    return TextStyle(
      color: palette.body,
      fontFamily: fontFamily,
      fontSize: 13,
      height: 1.55,
      fontWeight: FontWeight.w600,
    );
  }

  static TextStyle caption(AppPalette palette) {
    return TextStyle(
      color: palette.muted,
      fontFamily: fontFamily,
      fontSize: 11,
      fontWeight: FontWeight.w700,
    );
  }

  static const TextStyle button = TextStyle(
    color: Colors.white,
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w900,
  );
}
