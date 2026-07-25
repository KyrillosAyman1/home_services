import 'package:flutter/material.dart';

import '../../models/listing_service.dart';
import '../constants/app_colors.dart';

class ServiceVisual extends StatelessWidget {
  const ServiceVisual({
    required this.service,
    required this.borderRadius,
    super.key,
  });

  final ListingService service;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          Positioned.fill(
            child: Image.network(
              service.imageUrl,
              fit: BoxFit.cover,
              semanticLabel: service.name,
              loadingBuilder: (BuildContext context, Widget child,
                  ImageChunkEvent? loadingProgress) {
                if (loadingProgress == null) {
                  return child;
                }
                return _GradientFallback(service: service, showLoader: true);
              },
              errorBuilder: (_, __, ___) {
                return _GradientFallback(service: service);
              },
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: <Color>[
                    AppColors.alpha(Colors.black, 0.06),
                    Colors.transparent,
                    AppColors.alpha(Colors.black, 0.34),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            right: 18,
            bottom: 16,
            child: Icon(Icons.home_rounded,
                color: AppColors.alpha(Colors.white, 0.30), size: 62),
          ),
        ],
      ),
    );
  }
}

class _GradientFallback extends StatelessWidget {
  const _GradientFallback({
    required this.service,
    this.showLoader = false,
  });

  final ListingService service;
  final bool showLoader;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: service.colors,
        ),
      ),
      child: Center(
        child: showLoader
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Icon(
                Icons.image_not_supported_rounded,
                color: AppColors.alpha(Colors.white, 0.72),
                size: 32,
              ),
      ),
    );
  }
}
