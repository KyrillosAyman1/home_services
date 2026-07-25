import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/widgets/rating_stars.dart';
import '../../../core/widgets/service_visual.dart';
import '../../../models/listing_service.dart';

class DetailsHero extends StatefulWidget {
  const DetailsHero({
    required this.palette,
    required this.isDark,
    required this.service,
    required this.onBack,
    required this.onToggleTheme,
    super.key,
  });

  final AppPalette palette;
  final bool isDark;
  final ListingService service;
  final VoidCallback onBack;
  final VoidCallback onToggleTheme;

  @override
  State<DetailsHero> createState() => _DetailsHeroState();
}

class _DetailsHeroState extends State<DetailsHero> {
  bool _favorite = false;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = widget.palette;

    return SizedBox(
      height: AppDimensions.detailsHeroHeight,
      child: Stack(
        children: <Widget>[
          Positioned.fill(
            child: ServiceVisual(
                service: widget.service, borderRadius: BorderRadius.zero),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: <Color>[
                    AppColors.alpha(Colors.black, 0.34),
                    Colors.transparent,
                    AppColors.alpha(palette.surface, 0.96),
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Row(
                children: <Widget>[
                  RoundIconButton(
                    palette: palette,
                    icon: Icons.chevron_right_rounded,
                    color: Colors.white,
                    background: AppColors.alpha(Colors.black, 0.34),
                    onTap: widget.onBack,
                  ),
                  const Spacer(),
                  ThemeToggleButton(
                      palette: palette,
                      isDark: widget.isDark,
                      onTap: widget.onToggleTheme),
                  const SizedBox(width: 8),
                  RoundIconButton(
                    palette: palette,
                    icon: Icons.ios_share_rounded,
                    color: Colors.white,
                    background: AppColors.alpha(Colors.black, 0.34),
                    onTap: () {},
                  ),
                  const SizedBox(width: 8),
                  RoundIconButton(
                    palette: palette,
                    icon: _favorite
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    color: Colors.white,
                    background: _favorite
                        ? const Color(0xFFEF4444)
                        : AppColors.alpha(Colors.black, 0.34),
                    onTap: () => setState(() => _favorite = !_favorite),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 20,
            right: 20,
            bottom: 24,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    RatingStars(rating: widget.service.rating, size: 15),
                    const SizedBox(width: 7),
                    Text(
                      '${widget.service.rating}',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '(${widget.service.reviews} تقييم)',
                      style: TextStyle(
                          color: AppColors.alpha(Colors.white, 0.64),
                          fontSize: 11,
                          fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  widget.service.name,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w900),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
