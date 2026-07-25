import 'package:flutter/material.dart';

import '../../models/testimonial.dart';
import '../constants/app_colors.dart';
import '../constants/app_radii.dart';
import 'rating_stars.dart';

class TestimonialCard extends StatelessWidget {
  const TestimonialCard({
    required this.item,
    required this.palette,
    required this.width,
    this.compact = false,
    super.key,
  });

  final Testimonial item;
  final AppPalette palette;
  final double width;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Container(
        padding: EdgeInsets.all(compact ? 14 : 17),
        decoration: BoxDecoration(
          color: palette.card,
          borderRadius: BorderRadius.circular(AppRadii.xl),
          border: Border.all(color: palette.border),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color:
                  AppColors.alpha(Colors.black, palette.isDark ? 0.20 : 0.06),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Icon(Icons.format_quote_rounded,
                    color: AppColors.alpha(AppColors.primary, 0.55), size: 26),
                const Spacer(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.alpha(
                        AppColors.primary, palette.isDark ? 0.15 : 0.08),
                    borderRadius: BorderRadius.circular(AppRadii.pill),
                  ),
                  child: Text(
                    item.service,
                    style: const TextStyle(
                        color: AppColors.primary,
                        fontSize: 10,
                        fontWeight: FontWeight.w900),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Expanded(
              child: Text(
                item.review,
                maxLines: compact ? 2 : 3,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    color: palette.reviewText,
                    fontSize: 12.5,
                    height: 1.45,
                    fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: <Widget>[
                AvatarBadge(item: item, size: compact ? 36 : 42),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        item.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            color: palette.text,
                            fontSize: 13,
                            fontWeight: FontWeight.w900),
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: <Widget>[
                          RatingStars(rating: item.rating.toDouble(), size: 11),
                          const SizedBox(width: 7),
                          Text(item.location,
                              style: TextStyle(
                                  color: palette.muted,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class AvatarBadge extends StatelessWidget {
  const AvatarBadge({
    required this.item,
    required this.size,
    super.key,
  });

  final Testimonial item;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: item.colors),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          item.initials,
          style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: size * 0.32),
        ),
      ),
    );
  }
}
