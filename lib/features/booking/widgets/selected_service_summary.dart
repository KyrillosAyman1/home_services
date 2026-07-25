import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radii.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/rating_stars.dart';
import '../../../core/widgets/service_visual.dart';
import '../../../models/listing_service.dart';

class SelectedServiceSummary extends StatelessWidget {
  const SelectedServiceSummary({
    required this.palette,
    required this.service,
    super.key,
  });

  final AppPalette palette;
  final ListingService service;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: palette.card,
        borderRadius: BorderRadius.circular(AppRadii.xl),
        border: Border.all(color: palette.border),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: AppColors.alpha(Colors.black, palette.isDark ? 0.18 : 0.06),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: <Widget>[
          SizedBox(
            width: 92,
            height: 92,
            child: ServiceVisual(
                service: service, borderRadius: BorderRadius.circular(18)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.alpha(
                        AppColors.primary, palette.isDark ? 0.15 : 0.08),
                    borderRadius: BorderRadius.circular(AppRadii.pill),
                  ),
                  child: const Text(
                    'الخدمة المختارة',
                    style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 10,
                        fontWeight: FontWeight.w900),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  service.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.title(palette),
                ),
                const SizedBox(height: 4),
                Row(
                  children: <Widget>[
                    RatingStars(rating: service.rating, size: 13),
                    const SizedBox(width: 6),
                    Text('${service.rating} · ${service.duration}',
                        style: AppTextStyles.caption(palette)),
                  ],
                ),
                const SizedBox(height: 7),
                Text(service.price,
                    style: const TextStyle(
                        color: AppColors.primary,
                        fontSize: 16,
                        fontWeight: FontWeight.w900)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
