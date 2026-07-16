import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  color: AppTheme.secondary,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const SizedBox(width: 28, height: 5),
              ),
              const SizedBox(width: 8),
              DecoratedBox(
                decoration: BoxDecoration(
                  color: AppTheme.primary.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const SizedBox(width: 9, height: 5),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: textTheme.titleLarge?.copyWith(
              color: AppTheme.ink,
              fontSize: 22,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            subtitle,
            style: textTheme.bodyMedium?.copyWith(color: AppTheme.mutedInk),
          ),
        ],
      ),
    );
  }
}
