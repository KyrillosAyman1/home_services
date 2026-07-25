import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class RatingStars extends StatelessWidget {
  const RatingStars({
    required this.rating,
    this.size = 13,
    super.key,
  });

  final double rating;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List<Widget>.generate(5, (int index) {
        return Icon(
          index + 1 <= rating.round()
              ? Icons.star_rounded
              : Icons.star_border_rounded,
          color: AppColors.amber,
          size: size,
        );
      }),
    );
  }
}
