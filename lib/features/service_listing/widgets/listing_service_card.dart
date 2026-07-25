import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_radii.dart';
import '../../../core/widgets/meta_pill.dart';
import '../../../core/widgets/service_visual.dart';
import '../../../models/listing_service.dart';

class ListingServiceCard extends StatelessWidget {
  const ListingServiceCard({
    required this.palette,
    required this.service,
    required this.onTap,
    super.key,
  });

  final AppPalette palette;
  final ListingService service;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadii.xl),
        onTap: onTap,
        child: Ink(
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
              SizedBox(
                height: AppDimensions.serviceCardImageHeight,
                child: Stack(
                  children: <Widget>[
                    Positioned.fill(
                      child: ServiceVisual(
                        service: service,
                        borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(AppRadii.xl)),
                      ),
                    ),
                    if (service.tag != null)
                      Positioned(
                        top: 12,
                        right: 12,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: AppColors.alpha(AppColors.amber, 0.94),
                            borderRadius: BorderRadius.circular(AppRadii.pill),
                          ),
                          child: Text(
                            service.tag!,
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.w900),
                          ),
                        ),
                      ),
                    Positioned(
                      left: 12,
                      bottom: 12,
                      child: _RatingBadge(service: service),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            service.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                color: palette.text,
                                fontSize: 17,
                                fontWeight: FontWeight.w900),
                          ),
                        ),
                        Text(
                          service.price,
                          style: const TextStyle(
                              color: AppColors.primary,
                              fontSize: 16,
                              fontWeight: FontWeight.w900),
                        ),
                      ],
                    ),
                    const SizedBox(height: 7),
                    Text(
                      service.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: palette.body,
                          fontSize: 12.5,
                          height: 1.45,
                          fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: <Widget>[
                        MetaPill(
                            palette: palette,
                            icon: Icons.timer_rounded,
                            label: service.duration),
                        const SizedBox(width: 8),
                        MetaPill(
                            palette: palette,
                            icon: Icons.calendar_month_rounded,
                            label: 'متاح اليوم',
                            success: true),
                        const Spacer(),
                        Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(colors: service.colors),
                            borderRadius: BorderRadius.circular(17),
                          ),
                          child: const Icon(Icons.arrow_back_rounded,
                              color: Colors.white, size: 17),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RatingBadge extends StatelessWidget {
  const _RatingBadge({required this.service});

  final ListingService service;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.alpha(Colors.black, 0.58),
        borderRadius: BorderRadius.circular(AppRadii.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          const Icon(Icons.star_rounded, color: AppColors.amber, size: 13),
          const SizedBox(width: 4),
          Text('${service.rating}',
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w900)),
          const SizedBox(width: 4),
          Text(
            '(${service.reviews})',
            style: TextStyle(
                color: AppColors.alpha(Colors.white, 0.68),
                fontSize: 10,
                fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
