import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/feature_placeholder_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    required this.palette,
    required this.isDark,
    required this.onToggleTheme,
    required this.onNavTap,
    super.key,
  });

  final AppPalette palette;
  final bool isDark;
  final VoidCallback onToggleTheme;
  final ValueChanged<int> onNavTap;

  @override
  Widget build(BuildContext context) {
    return FeaturePlaceholderScreen(
      palette: palette,
      isDark: isDark,
      activeIndex: 3,
      title: 'حسابي',
      subtitle:
          'مساحة الملف الشخصي، العناوين، طرق الدفع، والتفضيلات جاهزة للتوسع عند إضافة باك اند.',
      icon: Icons.person_rounded,
      onToggleTheme: onToggleTheme,
      onNavTap: onNavTap,
    );
  }
}
