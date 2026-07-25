import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radii.dart';
import '../../../core/widgets/rating_stars.dart';
import '../../../models/listing_service.dart';

class RatingSummary extends StatelessWidget {
  const RatingSummary({
    required this.palette,
    required this.service,
    super.key,
  });

  final AppPalette palette;
  final ListingService service;

  @override
  Widget build(BuildContext context) {
    const List<({int stars, double value})> rows =
        <({int stars, double value})>[
      (stars: 5, value: .75),
      (stars: 4, value: .18),
      (stars: 3, value: .05),
      (stars: 2, value: .01),
      (stars: 1, value: .01),
    ];

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: palette.card,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        border: Border.all(color: palette.border),
      ),
      child: Row(
        children: <Widget>[
          Column(
            children: <Widget>[
              Text('${service.rating}',
                  style: TextStyle(
                      color: palette.text,
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      height: 1)),
              const SizedBox(height: 5),
              RatingStars(rating: service.rating, size: 10),
              const SizedBox(height: 4),
              Text('${service.reviews} تقييم',
                  style: TextStyle(
                      color: palette.muted,
                      fontSize: 10,
                      fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              children: rows.map((({int stars, double value}) row) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  child: Row(
                    children: <Widget>[
                      SizedBox(
                        width: 12,
                        child: Text('${row.stars}',
                            style: TextStyle(
                                color: palette.muted,
                                fontSize: 10,
                                fontWeight: FontWeight.w700)),
                      ),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(AppRadii.pill),
                          child: LinearProgressIndicator(
                            value: row.value,
                            minHeight: 7,
                            color: AppColors.primary,
                            backgroundColor: palette.divider,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      SizedBox(
                        width: 28,
                        child: Text(
                          '${(row.value * 100).round()}%',
                          textAlign: TextAlign.left,
                          style: TextStyle(
                              color: palette.muted,
                              fontSize: 10,
                              fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
