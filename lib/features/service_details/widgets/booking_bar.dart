import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../models/listing_service.dart';

class BookingBar extends StatelessWidget {
  const BookingBar({
    required this.palette,
    required this.service,
    required this.onBook,
    super.key,
  });

  final AppPalette palette;
  final ListingService service;
  final VoidCallback onBook;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: Container(
          padding: EdgeInsets.fromLTRB(
              20, 14, 20, MediaQuery.paddingOf(context).bottom + 12),
          decoration: BoxDecoration(
            color: palette.stickyBg,
            border: Border(top: BorderSide(color: palette.border)),
            boxShadow: <BoxShadow>[
              BoxShadow(
                color:
                    AppColors.alpha(Colors.black, palette.isDark ? 0.40 : 0.08),
                blurRadius: 30,
                offset: const Offset(0, -12),
              ),
            ],
          ),
          child: Row(
            children: <Widget>[
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text('يبدأ من',
                      style: TextStyle(
                          color: palette.muted,
                          fontSize: 11,
                          fontWeight: FontWeight.w700)),
                  Text(service.price,
                      style: const TextStyle(
                          color: AppColors.primary,
                          fontSize: 20,
                          fontWeight: FontWeight.w900)),
                ],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: GradientButton(
                  label: 'احجز الآن',
                  icon: Icons.local_fire_department_rounded,
                  onTap: onBook,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
