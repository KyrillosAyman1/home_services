import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radii.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/responsive.dart';

class TrustGrid extends StatelessWidget {
  const TrustGrid({required this.palette, super.key});

  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    const List<({IconData icon, String label})> items =
        <({IconData icon, String label})>[
      (icon: Icons.shield_rounded, label: 'خبراء موثّقون'),
      (icon: Icons.bolt_rounded, label: 'خدمة فورية'),
      (icon: Icons.savings_rounded, label: 'أفضل الأسعار'),
      (icon: Icons.star_rounded, label: 'تقييم 5 نجوم'),
      (icon: Icons.replay_circle_filled_rounded, label: 'ضمان الرضا'),
      (icon: Icons.phone_iphone_rounded, label: 'حجز سهل'),
    ];

    return Container(
      margin: EdgeInsets.symmetric(
          horizontal: Responsive.horizontalPadding(context)),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: palette.card,
        borderRadius: BorderRadius.circular(AppRadii.xl),
        border: Border.all(color: palette.border),
      ),
      child: Column(
        children: <Widget>[
          Text('لماذا تختار أي خدمة؟',
              textAlign: TextAlign.center,
              style: AppTextStyles.sectionTitle(palette)),
          const SizedBox(height: 15),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 1.18,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
            ),
            itemBuilder: (BuildContext context, int index) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Icon(items[index].icon, color: AppColors.primary, size: 25),
                  const SizedBox(height: 7),
                  Text(
                    items[index].label,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        color: palette.body,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
