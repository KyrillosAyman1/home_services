import 'package:flutter/material.dart';

class ServiceCategory {
  const ServiceCategory({
    required this.name,
    required this.description,
    required this.icon,
    required this.colors,
  });

  final String name;
  final String description;
  final IconData icon;
  final List<Color> colors;
}
