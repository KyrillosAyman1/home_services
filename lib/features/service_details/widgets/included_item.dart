import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radii.dart';

class IncludedItem extends StatelessWidget {
  const IncludedItem({
    required this.palette,
    required this.label,
    super.key,
  });

  final AppPalette palette;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.alpha(palette.success, palette.isDark ? 0.08 : 0.06),
        borderRadius: BorderRadius.circular(AppRadii.md),
        border: Border.all(color: AppColors.alpha(palette.success, 0.17)),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 24,
            height: 24,
            decoration:
                BoxDecoration(color: palette.success, shape: BoxShape.circle),
            child:
                const Icon(Icons.check_rounded, color: Colors.white, size: 16),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Text(label,
                style: TextStyle(
                    color: palette.text,
                    fontSize: 13,
                    fontWeight: FontWeight.w800)),
          ),
        ],
      ),
    );
  }
}
