import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class RatingStars extends StatelessWidget {
  const RatingStars({super.key, required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var index = 1; index <= 5; index++)
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 2),
            child: Icon(
              rating >= index - 0.25
                  ? Icons.star_rounded
                  : rating >= index - 0.75
                  ? Icons.star_half_rounded
                  : Icons.star_border_rounded,
              color: AppTheme.tertiary,
              size: 18,
            ),
          ),
        const SizedBox(width: 4),
        Text(
          rating.toStringAsFixed(rating == rating.roundToDouble() ? 0 : 1),
          style: const TextStyle(
            color: AppTheme.ink,
            fontSize: 12,
            fontWeight: FontWeight.w800,
            letterSpacing: 0,
          ),
        ),
      ],
    );
  }
}
