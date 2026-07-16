import 'package:flutter/material.dart';

class ServiceItem {
  const ServiceItem({
    required this.name,
    required this.description,
    required this.icon,
    required this.accentColor,
    required this.priceLabel,
    required this.timeLabel,
    required this.badgeLabel,
  });

  final String name;
  final String description;
  final IconData icon;
  final Color accentColor;
  final String priceLabel;
  final String timeLabel;
  final String badgeLabel;
}
