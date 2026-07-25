import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_buttons.dart';

class HomeTopBar extends StatelessWidget {
  const HomeTopBar({
    required this.palette,
    required this.isDark,
    required this.onToggleTheme,
    super.key,
  });

  final AppPalette palette;
  final bool isDark;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 8),
      child: Row(
        children: <Widget>[
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                  colors: <Color>[AppColors.primary, AppColors.violet]),
              borderRadius: BorderRadius.circular(14),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: AppColors.alpha(AppColors.primary, 0.36),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: const Icon(Icons.home_repair_service_rounded,
                color: Colors.white, size: 22),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(AppStrings.appName,
                    style: AppTextStyles.title(palette).copyWith(fontSize: 18)),
                Row(
                  children: <Widget>[
                    Icon(Icons.location_on_rounded,
                        color: palette.muted, size: 13),
                    const SizedBox(width: 3),
                    Text(AppStrings.location,
                        style: AppTextStyles.caption(palette)),
                  ],
                ),
              ],
            ),
          ),
          ThemeToggleButton(
              palette: palette, isDark: isDark, onTap: onToggleTheme),
          const SizedBox(width: 8),
          RoundIconButton(
              palette: palette,
              icon: Icons.notifications_none_rounded,
              onTap: () {}),
        ],
      ),
    );
  }
}
