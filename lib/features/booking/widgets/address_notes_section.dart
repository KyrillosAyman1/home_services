import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radii.dart';
import '../../../core/constants/app_text_styles.dart';

class AddressNotesSection extends StatelessWidget {
  const AddressNotesSection({
    required this.palette,
    required this.addressController,
    required this.notesController,
    super.key,
  });

  final AppPalette palette;
  final TextEditingController addressController;
  final TextEditingController notesController;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            const Icon(Icons.location_on_rounded,
                color: AppColors.primary, size: 18),
            const SizedBox(width: 7),
            Text('العنوان والملاحظات',
                style: AppTextStyles.sectionTitle(palette)),
          ],
        ),
        const SizedBox(height: 12),
        _BookingTextField(
          palette: palette,
          controller: addressController,
          icon: Icons.my_location_rounded,
          label: 'Address / Location',
          hint: 'اكتب عنوان الخدمة بالتفصيل',
          minLines: 2,
          maxLines: 3,
        ),
        const SizedBox(height: 12),
        _BookingTextField(
          palette: palette,
          controller: notesController,
          icon: Icons.edit_note_rounded,
          label: 'Additional Notes',
          hint: 'مثال: يوجد أطفال في المنزل، الرجاء استخدام مواد بدون رائحة',
          minLines: 3,
          maxLines: 5,
        ),
      ],
    );
  }
}

class _BookingTextField extends StatelessWidget {
  const _BookingTextField({
    required this.palette,
    required this.controller,
    required this.icon,
    required this.label,
    required this.hint,
    required this.minLines,
    required this.maxLines,
  });

  final AppPalette palette;
  final TextEditingController controller;
  final IconData icon;
  final String label;
  final String hint;
  final int minLines;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
      decoration: BoxDecoration(
        color: palette.card,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        border: Border.all(color: palette.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: AppColors.alpha(
                  AppColors.primary, palette.isDark ? 0.13 : 0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primary, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: controller,
              minLines: minLines,
              maxLines: maxLines,
              style: TextStyle(
                  color: palette.text,
                  fontSize: 13,
                  fontWeight: FontWeight.w700),
              decoration: InputDecoration(
                labelText: label,
                hintText: hint,
                labelStyle: TextStyle(
                    color: palette.muted,
                    fontSize: 12,
                    fontWeight: FontWeight.w800),
                hintStyle: TextStyle(
                    color: palette.muted,
                    fontSize: 12,
                    fontWeight: FontWeight.w600),
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
