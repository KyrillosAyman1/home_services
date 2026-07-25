import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radii.dart';
import '../../../core/constants/app_text_styles.dart';

class DatePickerSection extends StatelessWidget {
  const DatePickerSection({
    required this.palette,
    required this.selectedDate,
    required this.onChanged,
    super.key,
  });

  final AppPalette palette;
  final DateTime selectedDate;
  final ValueChanged<DateTime> onChanged;

  @override
  Widget build(BuildContext context) {
    final DateTime today = DateTime.now();
    final List<DateTime> dates = List<DateTime>.generate(7, (int index) {
      final DateTime value = today.add(Duration(days: index));
      return DateTime(value.year, value.month, value.day);
    });

    return _BookingSection(
      palette: palette,
      title: 'اختار التاريخ',
      icon: Icons.calendar_month_rounded,
      child: SizedBox(
        height: 84,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          itemCount: dates.length,
          separatorBuilder: (_, __) => const SizedBox(width: 10),
          itemBuilder: (BuildContext context, int index) {
            final DateTime date = dates[index];
            final bool selected = _isSameDay(date, selectedDate);
            return _DateCard(
              palette: palette,
              date: date,
              selected: selected,
              label: index == 0
                  ? 'اليوم'
                  : index == 1
                      ? 'غدًا'
                      : _weekdayName(date.weekday),
              onTap: () => onChanged(date),
            );
          },
        ),
      ),
    );
  }

  bool _isSameDay(DateTime first, DateTime second) {
    return first.year == second.year &&
        first.month == second.month &&
        first.day == second.day;
  }

  String _weekdayName(int weekday) {
    return switch (weekday) {
      DateTime.saturday => 'السبت',
      DateTime.sunday => 'الأحد',
      DateTime.monday => 'الإثنين',
      DateTime.tuesday => 'الثلاثاء',
      DateTime.wednesday => 'الأربعاء',
      DateTime.thursday => 'الخميس',
      DateTime.friday => 'الجمعة',
      _ => '',
    };
  }
}

class _DateCard extends StatelessWidget {
  const _DateCard({
    required this.palette,
    required this.date,
    required this.selected,
    required this.label,
    required this.onTap,
  });

  final AppPalette palette;
  final DateTime date;
  final bool selected;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(AppRadii.lg),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: 76,
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : palette.cardAlt,
          borderRadius: BorderRadius.circular(AppRadii.lg),
          border:
              Border.all(color: selected ? AppColors.primary : palette.border),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: selected ? Colors.white : palette.muted,
                fontSize: 11,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              '${date.day}',
              style: TextStyle(
                color: selected ? Colors.white : palette.text,
                fontSize: 22,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BookingSection extends StatelessWidget {
  const _BookingSection({
    required this.palette,
    required this.title,
    required this.icon,
    required this.child,
  });

  final AppPalette palette;
  final String title;
  final IconData icon;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            Icon(icon, color: AppColors.primary, size: 18),
            const SizedBox(width: 7),
            Text(title, style: AppTextStyles.sectionTitle(palette)),
          ],
        ),
        const SizedBox(height: 12),
        child,
      ],
    );
  }
}
