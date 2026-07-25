import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';

class SectionTitle extends StatelessWidget {
  const SectionTitle({
    required this.palette,
    required this.title,
    required this.subtitle,
    this.action,
    this.onAction,
    super.key,
  });

  final AppPalette palette;
  final String title;
  final String subtitle;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(title, style: AppTextStyles.title(palette)),
              const SizedBox(height: 2),
              Text(subtitle, style: AppTextStyles.caption(palette)),
            ],
          ),
        ),
        if (action != null)
          TextButton.icon(
            onPressed: onAction,
            style: TextButton.styleFrom(
              foregroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(horizontal: 6),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            icon: const Icon(Icons.chevron_left_rounded, size: 16),
            label: Text(action!,
                style:
                    const TextStyle(fontWeight: FontWeight.w900, fontSize: 12)),
          ),
      ],
    );
  }
}
