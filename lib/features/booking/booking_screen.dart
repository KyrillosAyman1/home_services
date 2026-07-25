import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/utils/price_utils.dart';
import '../../core/utils/responsive.dart';
import '../../models/listing_service.dart';
import 'widgets/address_notes_section.dart';
import 'widgets/booking_app_bar.dart';
import 'widgets/booking_summary_card.dart';
import 'widgets/date_picker_section.dart';
import 'widgets/selected_service_summary.dart';
import 'widgets/time_picker_section.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({
    required this.palette,
    required this.isDark,
    required this.service,
    required this.onToggleTheme,
    required this.onBack,
    required this.onNavTap,
    super.key,
  });

  final AppPalette palette;
  final bool isDark;
  final ListingService service;
  final VoidCallback onToggleTheme;
  final VoidCallback onBack;
  final ValueChanged<int> onNavTap;

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  late DateTime _selectedDate;
  String _selectedTime = '10:00 صباحًا';
  final TextEditingController _addressController = TextEditingController(
    text: 'سوهاج - شارع الجمهورية - عمارة 12',
  );
  final TextEditingController _notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _selectedDate = DateTime.now().add(const Duration(days: 1));
  }

  @override
  void dispose() {
    _addressController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = widget.palette;
    final int servicePrice = PriceUtils.extractAmount(widget.service.price);
    const int visitFee = 25;
    const int firstOrderDiscount = 20;
    final int total = servicePrice + visitFee - firstOrderDiscount;

    return Scaffold(
      backgroundColor: palette.surface,
      body: Responsive.maxWidth(
        child: Stack(
          children: <Widget>[
            SafeArea(
              bottom: false,
              child: ListView(
                padding: EdgeInsets.fromLTRB(
                  Responsive.horizontalPadding(context),
                  12,
                  Responsive.horizontalPadding(context),
                  146,
                ),
                physics: const BouncingScrollPhysics(),
                children: <Widget>[
                  BookingAppBar(
                    palette: palette,
                    isDark: widget.isDark,
                    onBack: widget.onBack,
                    onToggleTheme: widget.onToggleTheme,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  SelectedServiceSummary(
                      palette: palette, service: widget.service),
                  const SizedBox(height: AppSpacing.xxl),
                  DatePickerSection(
                    palette: palette,
                    selectedDate: _selectedDate,
                    onChanged: (DateTime date) =>
                        setState(() => _selectedDate = date),
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  TimePickerSection(
                    palette: palette,
                    selectedTime: _selectedTime,
                    onChanged: (String time) =>
                        setState(() => _selectedTime = time),
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  AddressNotesSection(
                    palette: palette,
                    addressController: _addressController,
                    notesController: _notesController,
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  BookingSummaryCard(
                    palette: palette,
                    service: widget.service,
                    selectedDate: _selectedDate,
                    selectedTime: _selectedTime,
                    address: _addressController.text,
                    servicePrice: servicePrice,
                    visitFee: visitFee,
                    discount: firstOrderDiscount,
                    total: total,
                  ),
                ],
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: _ConfirmBookingBar(
                palette: palette,
                total: total,
                onConfirm: () => _showConfirmationSheet(total),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showConfirmationSheet(int total) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: widget.palette.card,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: widget.palette.border),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    color: AppColors.alpha(widget.palette.success, 0.14),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.check_rounded,
                      color: widget.palette.success, size: 34),
                ),
                const SizedBox(height: 14),
                Text('تم تأكيد الحجز',
                    style: AppTextStyles.title(widget.palette)),
                const SizedBox(height: 8),
                Text(
                  'سيصل فريق ${widget.service.name} في $_selectedTime، والإجمالي ${PriceUtils.formatEgp(total)}.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.body(widget.palette),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      widget.onNavTap(2);
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                    ),
                    child: const Text('عرض الحجوزات',
                        style: TextStyle(fontWeight: FontWeight.w900)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ConfirmBookingBar extends StatelessWidget {
  const _ConfirmBookingBar({
    required this.palette,
    required this.total,
    required this.onConfirm,
  });

  final AppPalette palette;
  final int total;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
          20, 14, 20, MediaQuery.paddingOf(context).bottom + 12),
      decoration: BoxDecoration(
        color: palette.stickyBg,
        border: Border(top: BorderSide(color: palette.border)),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: AppColors.alpha(Colors.black, palette.isDark ? 0.38 : 0.08),
            blurRadius: 28,
            offset: const Offset(0, -10),
          ),
        ],
      ),
      child: Row(
        children: <Widget>[
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('الإجمالي', style: AppTextStyles.caption(palette)),
              Text(
                PriceUtils.formatEgp(total),
                style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 20,
                    fontWeight: FontWeight.w900),
              ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: FilledButton.icon(
              onPressed: onConfirm,
              icon: const Icon(Icons.verified_rounded, size: 18),
              label: const Text('تأكيد الحجز'),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18)),
                textStyle:
                    const TextStyle(fontWeight: FontWeight.w900, fontSize: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
