import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radii.dart';
import '../../../models/listing_service.dart';

class QuickInfoCard extends StatelessWidget {
  const QuickInfoCard({
    required this.palette,
    required this.service,
    super.key,
  });

  final AppPalette palette;
  final ListingService service;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: palette.card,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        border: Border.all(color: palette.border),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text('يبدأ من',
                    style: TextStyle(
                        color: palette.muted,
                        fontSize: 11,
                        fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(service.price,
                    style: const TextStyle(
                        color: AppColors.primary,
                        fontSize: 22,
                        fontWeight: FontWeight.w900)),
              ],
            ),
          ),
          Container(width: 1, height: 42, color: palette.divider),
          const SizedBox(width: 12),
          Expanded(
            child: _InlineInfo(
                palette: palette,
                icon: Icons.timer_rounded,
                label: 'مدة التنفيذ',
                value: service.duration),
          ),
          Container(width: 1, height: 42, color: palette.divider),
          const SizedBox(width: 12),
          Expanded(
            child: _InlineInfo(
              palette: palette,
              icon: Icons.calendar_month_rounded,
              label: 'التوفر',
              value: 'متاح اليوم',
              success: true,
            ),
          ),
        ],
      ),
    );
  }
}

class _InlineInfo extends StatelessWidget {
  const _InlineInfo({
    required this.palette,
    required this.icon,
    required this.label,
    required this.value,
    this.success = false,
  });

  final AppPalette palette;
  final IconData icon;
  final String label;
  final String value;
  final bool success;

  @override
  Widget build(BuildContext context) {
    final Color color = success ? palette.success : AppColors.primary;

    return Row(
      children: <Widget>[
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
              color: AppColors.alpha(color, 0.10),
              borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: color, size: 16),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    color: palette.muted,
                    fontSize: 10,
                    fontWeight: FontWeight.w700),
              ),
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    color: success ? palette.success : palette.text,
                    fontSize: 12,
                    fontWeight: FontWeight.w900),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
