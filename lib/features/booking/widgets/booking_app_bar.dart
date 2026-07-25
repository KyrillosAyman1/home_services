import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_buttons.dart';

class BookingAppBar extends StatelessWidget {
  const BookingAppBar({
    required this.palette,
    required this.isDark,
    required this.onBack,
    required this.onToggleTheme,
    super.key,
  });

  final AppPalette palette;
  final bool isDark;
  final VoidCallback onBack;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        RoundIconButton(
            palette: palette, icon: Icons.chevron_right_rounded, onTap: onBack),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('تأكيد الحجز', style: AppTextStyles.title(palette)),
              Text('اختار الموعد والعنوان المناسبين',
                  style: AppTextStyles.caption(palette)),
            ],
          ),
        ),
        ThemeToggleButton(
            palette: palette, isDark: isDark, onTap: onToggleTheme),
      ],
    );
  }
}
