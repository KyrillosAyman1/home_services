import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../utils/responsive.dart';
import 'app_buttons.dart';
import 'bottom_nav_bar.dart';

class FeaturePlaceholderScreen extends StatelessWidget {
  const FeaturePlaceholderScreen({
    required this.palette,
    required this.isDark,
    required this.activeIndex,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onToggleTheme,
    required this.onNavTap,
    super.key,
  });

  final AppPalette palette;
  final bool isDark;
  final int activeIndex;
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onToggleTheme;
  final ValueChanged<int> onNavTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: palette.surface,
      body: Responsive.maxWidth(
        child: Stack(
          children: <Widget>[
            SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 110),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Expanded(
                            child: Text(title,
                                style: AppTextStyles.title(palette))),
                        ThemeToggleButton(
                            palette: palette,
                            isDark: isDark,
                            onTap: onToggleTheme),
                      ],
                    ),
                    const SizedBox(height: 22),
                    Expanded(
                      child: Center(
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(26),
                          decoration: BoxDecoration(
                            color: palette.card,
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(color: palette.border),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Container(
                                width: 64,
                                height: 64,
                                decoration: BoxDecoration(
                                  gradient: AppColors.primaryGradient,
                                  borderRadius: BorderRadius.circular(22),
                                ),
                                child:
                                    Icon(icon, color: Colors.white, size: 32),
                              ),
                              const SizedBox(height: 16),
                              Text(title,
                                  textAlign: TextAlign.center,
                                  style: AppTextStyles.title(palette)),
                              const SizedBox(height: 8),
                              Text(subtitle,
                                  textAlign: TextAlign.center,
                                  style: AppTextStyles.body(palette)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: AppBottomNavBar(
                  palette: palette, activeIndex: activeIndex, onTap: onNavTap),
            ),
          ],
        ),
      ),
    );
  }
}
