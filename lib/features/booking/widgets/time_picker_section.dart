import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radii.dart';
import '../../../core/constants/app_text_styles.dart';

class TimePickerSection extends StatelessWidget {
  const TimePickerSection({
    required this.palette,
    required this.selectedTime,
    required this.onChanged,
    super.key,
  });

  final AppPalette palette;
  final String selectedTime;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    const List<String> slots = <String>[
      '09:00 صباحًا',
      '10:00 صباحًا',
      '12:00 مساءً',
      '02:00 مساءً',
      '04:00 مساءً',
      '06:00 مساءً',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            const Icon(Icons.schedule_rounded,
                color: AppColors.primary, size: 18),
            const SizedBox(width: 7),
            Text('اختار الوقت', style: AppTextStyles.sectionTitle(palette)),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: slots.map((String time) {
            final bool selected = time == selectedTime;
            return ChoiceChip(
              selected: selected,
              showCheckmark: false,
              onSelected: (_) => onChanged(time),
              label: Text(time),
              labelStyle: TextStyle(
                color: selected ? Colors.white : palette.chipText,
                fontSize: 12,
                fontWeight: FontWeight.w900,
              ),
              backgroundColor: palette.chipBg,
              selectedColor: AppColors.primary,
              side: BorderSide(
                  color: selected ? AppColors.primary : palette.border),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadii.pill)),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            );
          }).toList(),
        ),
      ],
    );
  }
}
