import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radii.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/price_utils.dart';
import '../../../models/listing_service.dart';

class BookingSummaryCard extends StatelessWidget {
  const BookingSummaryCard({
    required this.palette,
    required this.service,
    required this.selectedDate,
    required this.selectedTime,
    required this.address,
    required this.servicePrice,
    required this.visitFee,
    required this.discount,
    required this.total,
    super.key,
  });

  final AppPalette palette;
  final ListingService service;
  final DateTime selectedDate;
  final String selectedTime;
  final String address;
  final int servicePrice;
  final int visitFee;
  final int discount;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: palette.card,
        borderRadius: BorderRadius.circular(AppRadii.xl),
        border: Border.all(color: palette.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              const Icon(Icons.receipt_long_rounded,
                  color: AppColors.primary, size: 18),
              const SizedBox(width: 7),
              Text('ملخص الحجز', style: AppTextStyles.sectionTitle(palette)),
            ],
          ),
          const SizedBox(height: 14),
          _SummaryLine(palette: palette, label: 'الخدمة', value: service.name),
          _SummaryLine(
              palette: palette,
              label: 'التاريخ',
              value:
                  '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}'),
          _SummaryLine(palette: palette, label: 'الوقت', value: selectedTime),
          _SummaryLine(
            palette: palette,
            label: 'العنوان',
            value: address.trim().isEmpty ? 'لم يتم تحديد العنوان' : address,
            maxLines: 2,
          ),
          Divider(height: 24, color: palette.divider),
          _PriceLine(
              palette: palette,
              label: 'سعر الخدمة',
              value: PriceUtils.formatEgp(servicePrice)),
          _PriceLine(
              palette: palette,
              label: 'رسوم الزيارة',
              value: PriceUtils.formatEgp(visitFee)),
          _PriceLine(
              palette: palette,
              label: 'خصم أول طلب',
              value: '- ${PriceUtils.formatEgp(discount)}',
              positive: true),
          Divider(height: 24, color: palette.divider),
          Row(
            children: <Widget>[
              Expanded(
                  child: Text('Total Price',
                      style:
                          AppTextStyles.title(palette).copyWith(fontSize: 15))),
              Text(
                PriceUtils.formatEgp(total),
                style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 22,
                    fontWeight: FontWeight.w900),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SummaryLine extends StatelessWidget {
  const _SummaryLine({
    required this.palette,
    required this.label,
    required this.value,
    this.maxLines = 1,
  });

  final AppPalette palette;
  final String label;
  final String value;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            width: 72,
            child: Text(label, style: AppTextStyles.caption(palette)),
          ),
          Expanded(
            child: Text(
              value,
              maxLines: maxLines,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                  color: palette.text,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
  }
}

class _PriceLine extends StatelessWidget {
  const _PriceLine({
    required this.palette,
    required this.label,
    required this.value,
    this.positive = false,
  });

  final AppPalette palette;
  final String label;
  final String value;
  final bool positive;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: <Widget>[
          Expanded(
              child: Text(label,
                  style: TextStyle(
                      color: palette.body,
                      fontSize: 12,
                      fontWeight: FontWeight.w700))),
          Text(
            value,
            style: TextStyle(
              color: positive ? palette.success : palette.text,
              fontSize: 12,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}
