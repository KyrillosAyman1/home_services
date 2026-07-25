import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radii.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/responsive.dart';
import '../../../models/home_stat.dart';

class StatsBar extends StatelessWidget {
  const StatsBar({
    required this.palette,
    required this.stats,
    super.key,
  });

  final AppPalette palette;
  final List<HomeStat> stats;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
          horizontal: Responsive.horizontalPadding(context)),
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: palette.card,
        borderRadius: BorderRadius.circular(AppRadii.xl),
        border: Border.all(color: palette.border),
      ),
      child: Row(
        children: <Widget>[
          for (int index = 0; index < stats.length; index++) ...<Widget>[
            Expanded(
              child: Column(
                children: <Widget>[
                  Text(stats[index].value,
                      style:
                          AppTextStyles.title(palette).copyWith(fontSize: 20)),
                  const SizedBox(height: 3),
                  Text(stats[index].label,
                      style: AppTextStyles.caption(palette)),
                ],
              ),
            ),
            if (index != stats.length - 1)
              Container(width: 1, height: 36, color: palette.divider),
          ],
        ],
      ),
    );
  }
}
