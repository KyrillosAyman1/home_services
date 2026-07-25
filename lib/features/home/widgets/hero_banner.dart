import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radii.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/app_buttons.dart';

class HeroBanner extends StatelessWidget {
  const HeroBanner({
    required this.palette,
    required this.onBook,
    required this.onExplore,
    super.key,
  });

  final AppPalette palette;
  final VoidCallback onBook;
  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(Responsive.horizontalPadding(context), 12,
          Responsive.horizontalPadding(context), 0),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: palette.heroGradient,
        borderRadius: BorderRadius.circular(AppRadii.xxl),
        border: Border.all(
            color: palette.isDark
                ? AppColors.alpha(Colors.white, 0.08)
                : AppColors.alpha(AppColors.primary, 0.12)),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: palette.isDark
                ? AppColors.alpha(Colors.black, 0.42)
                : AppColors.alpha(AppColors.primary, 0.12),
            blurRadius: 34,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              color: AppColors.alpha(
                  AppColors.primary, palette.isDark ? 0.20 : 0.09),
              borderRadius: BorderRadius.circular(AppRadii.pill),
              border:
                  Border.all(color: AppColors.alpha(AppColors.primary, 0.28)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(Icons.auto_awesome_rounded,
                    size: 15,
                    color: palette.isDark
                        ? const Color(0xFF60A5FA)
                        : AppColors.primary),
                const SizedBox(width: 6),
                Text(
                  'أهلًا مريم',
                  style: TextStyle(
                    color: palette.isDark
                        ? const Color(0xFF93C5FD)
                        : AppColors.primaryDark,
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(AppStrings.homeHeadline, style: AppTextStyles.headline(palette)),
          const SizedBox(height: 10),
          Text(AppStrings.homeBody, style: AppTextStyles.body(palette)),
          const SizedBox(height: 18),
          Row(
            children: <Widget>[
              Expanded(
                  child: GradientButton(
                      label: 'احجز خدمة',
                      icon: Icons.flash_on_rounded,
                      onTap: onBook)),
              const SizedBox(width: 10),
              Expanded(
                child: OutlineActionButton(
                  palette: palette,
                  label: 'استكشف',
                  icon: Icons.arrow_back_rounded,
                  onTap: onExplore,
                ),
              ),
            ],
          ),
          const SizedBox(height: 13),
          Row(
            children: <Widget>[
              Icon(Icons.verified_rounded, color: palette.success, size: 16),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'أكثر من 12,000 طلب ناجح في سوهاج',
                  style: AppTextStyles.caption(palette),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
