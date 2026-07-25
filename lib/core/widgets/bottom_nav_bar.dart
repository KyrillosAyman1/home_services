import 'dart:ui';

import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({
    required this.palette,
    required this.activeIndex,
    required this.onTap,
    super.key,
  });

  final AppPalette palette;
  final int activeIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    const List<({IconData icon, String label})> items =
        <({IconData icon, String label})>[
      (icon: Icons.home_rounded, label: 'الرئيسية'),
      (icon: Icons.work_rounded, label: 'الخدمات'),
      (icon: Icons.calendar_month_rounded, label: 'الحجوزات'),
      (icon: Icons.person_rounded, label: 'حسابي'),
    ];

    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
        child: Container(
          padding: EdgeInsets.fromLTRB(
              16, 11, 16, MediaQuery.paddingOf(context).bottom + 10),
          decoration: BoxDecoration(
            color: palette.navBg,
            border: Border(top: BorderSide(color: palette.border)),
            boxShadow: <BoxShadow>[
              BoxShadow(
                color:
                    AppColors.alpha(Colors.black, palette.isDark ? 0.32 : 0.07),
                blurRadius: 30,
                offset: const Offset(0, -10),
              ),
            ],
          ),
          child: Row(
            children: List<Widget>.generate(items.length, (int index) {
              final bool isActive = activeIndex == index;
              return Expanded(
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => onTap(index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: isActive
                          ? AppColors.alpha(
                              AppColors.primary, palette.isDark ? 0.13 : 0.09)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Icon(items[index].icon,
                            size: 22,
                            color: isActive
                                ? AppColors.primary
                                : palette.navInactive),
                        const SizedBox(height: 4),
                        Text(
                          items[index].label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: isActive
                                ? AppColors.primary
                                : palette.navInactive,
                            fontSize: 10,
                            fontWeight:
                                isActive ? FontWeight.w900 : FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
