import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_radii.dart';

class AppSearchField extends StatelessWidget {
  const AppSearchField({
    required this.palette,
    required this.controller,
    required this.onChanged,
    super.key,
  });

  final AppPalette palette;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: palette.searchBg,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        border: Border.all(color: palette.border),
        boxShadow: <BoxShadow>[
          BoxShadow(
              color: AppColors.alpha(Colors.black, 0.05),
              blurRadius: 12,
              offset: const Offset(0, 4)),
        ],
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        textInputAction: TextInputAction.search,
        style: TextStyle(
            color: palette.text, fontSize: 14, fontWeight: FontWeight.w700),
        decoration: InputDecoration(
          icon: const Icon(Icons.search_rounded,
              color: Color(0xFF60A5FA), size: 20),
          hintText: 'ابحث عن خدمة...',
          hintStyle: TextStyle(
              color: palette.muted, fontSize: 13, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
