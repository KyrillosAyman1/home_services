import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/app_buttons.dart';

class ListingAppBar extends StatelessWidget {
  const ListingAppBar({
    required this.palette,
    required this.isDark,
    required this.count,
    required this.onBack,
    required this.onToggleTheme,
    super.key,
  });

  final AppPalette palette;
  final bool isDark;
  final int count;
  final VoidCallback onBack;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(Responsive.horizontalPadding(context), 12,
          Responsive.horizontalPadding(context), 8),
      child: Row(
        children: <Widget>[
          RoundIconButton(
              palette: palette,
              icon: Icons.chevron_right_rounded,
              onTap: onBack),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text('خدمات التنظيف', style: AppTextStyles.title(palette)),
                Text('$count خدمة متاحة',
                    style: AppTextStyles.caption(palette)),
              ],
            ),
          ),
          ThemeToggleButton(
              palette: palette, isDark: isDark, onTap: onToggleTheme),
          const SizedBox(width: 8),
          RoundIconButton(
              palette: palette, icon: Icons.tune_rounded, onTap: () {}),
        ],
      ),
    );
  }
}
