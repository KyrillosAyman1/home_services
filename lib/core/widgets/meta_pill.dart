import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_radii.dart';

class MetaPill extends StatelessWidget {
  const MetaPill({
    required this.palette,
    required this.icon,
    required this.label,
    this.success = false,
    super.key,
  });

  final AppPalette palette;
  final IconData icon;
  final String label;
  final bool success;

  @override
  Widget build(BuildContext context) {
    final Color color = success ? palette.success : AppColors.primary;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.alpha(color, palette.isDark ? 0.12 : 0.08),
        borderRadius: BorderRadius.circular(AppRadii.pill),
        border: Border.all(color: AppColors.alpha(color, 0.18)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(icon, color: color, size: 13),
          const SizedBox(width: 5),
          Text(label,
              style: TextStyle(
                  color: color, fontSize: 11, fontWeight: FontWeight.w900)),
        ],
      ),
    );
  }
}
