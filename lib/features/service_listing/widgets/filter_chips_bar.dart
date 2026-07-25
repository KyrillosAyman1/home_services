import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radii.dart';
import '../../../core/utils/responsive.dart';

class FilterChipsBar extends StatelessWidget {
  const FilterChipsBar({
    required this.palette,
    required this.activeChip,
    required this.onChanged,
    super.key,
  });

  final AppPalette palette;
  final String activeChip;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    const List<({IconData icon, String label})> chips =
        <({IconData icon, String label})>[
      (icon: Icons.widgets_rounded, label: 'الكل'),
      (icon: Icons.trending_up_rounded, label: 'الأكثر طلبًا'),
      (icon: Icons.star_rounded, label: 'الأعلى تقييمًا'),
      (icon: Icons.location_on_rounded, label: 'الأقرب'),
      (icon: Icons.auto_awesome_rounded, label: 'الأحدث'),
    ];

    return SizedBox(
      height: 38,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(
            horizontal: Responsive.horizontalPadding(context)),
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: chips.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (BuildContext context, int index) {
          final bool active = chips[index].label == activeChip;
          return ChoiceChip(
            selected: active,
            showCheckmark: false,
            onSelected: (_) => onChanged(chips[index].label),
            label: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(chips[index].icon,
                    size: 13, color: active ? Colors.white : palette.chipText),
                const SizedBox(width: 5),
                Text(chips[index].label),
              ],
            ),
            labelStyle: TextStyle(
              color: active ? Colors.white : palette.chipText,
              fontSize: 12,
              fontWeight: active ? FontWeight.w900 : FontWeight.w700,
            ),
            backgroundColor: palette.chipBg,
            selectedColor: AppColors.primary,
            side:
                BorderSide(color: active ? AppColors.primary : palette.border),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadii.pill)),
            padding: const EdgeInsets.symmetric(horizontal: 10),
          );
        },
      ),
    );
  }
}
