import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_radii.dart';
import '../constants/app_text_styles.dart';

class RoundIconButton extends StatelessWidget {
  const RoundIconButton({
    required this.palette,
    required this.icon,
    required this.onTap,
    this.color,
    this.background,
    super.key,
  });

  final AppPalette palette;
  final IconData icon;
  final VoidCallback onTap;
  final Color? color;
  final Color? background;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadii.lg),
        onTap: onTap,
        child: Ink(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: background ?? palette.iconBg,
            borderRadius: BorderRadius.circular(AppRadii.lg),
            border: Border.all(color: palette.iconBorder),
          ),
          child: Icon(icon, color: color ?? palette.icon, size: 20),
        ),
      ),
    );
  }
}

class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({
    required this.palette,
    required this.isDark,
    required this.onTap,
    super.key,
  });

  final AppPalette palette;
  final bool isDark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return RoundIconButton(
      palette: palette,
      icon: isDark ? Icons.wb_sunny_rounded : Icons.dark_mode_rounded,
      color: isDark ? AppColors.amber : AppColors.slate600,
      onTap: onTap,
    );
  }
}

class GradientButton extends StatelessWidget {
  const GradientButton({
    required this.label,
    required this.icon,
    required this.onTap,
    super.key,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadii.md),
        onTap: onTap,
        child: Ink(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(AppRadii.md),
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: AppColors.alpha(AppColors.primary, 0.38),
                blurRadius: 20,
                offset: const Offset(0, 9),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Icon(icon, color: Colors.white, size: 17),
              const SizedBox(width: 7),
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.button,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OutlineActionButton extends StatelessWidget {
  const OutlineActionButton({
    required this.palette,
    required this.label,
    required this.icon,
    required this.onTap,
    super.key,
  });

  final AppPalette palette;
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color foreground =
        palette.isDark ? const Color(0xFFCBD5E1) : AppColors.primaryDark;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadii.md),
        onTap: onTap,
        child: Ink(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
          decoration: BoxDecoration(
            color: AppColors.alpha(Colors.white, palette.isDark ? 0.06 : 0.78),
            borderRadius: BorderRadius.circular(AppRadii.md),
            border: Border.all(
                color: AppColors.alpha(
                    Colors.white, palette.isDark ? 0.12 : 0.18)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Icon(icon, color: foreground, size: 17),
              const SizedBox(width: 7),
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.button.copyWith(color: foreground),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
