import 'package:flutter/material.dart';

class Testimonial {
  const Testimonial({
    required this.name,
    required this.role,
    required this.initials,
    required this.rating,
    required this.feedback,
    required this.accentColor,
    required this.serviceName,
  });

  final String name;
  final String role;
  final String initials;
  final double rating;
  final String feedback;
  final Color accentColor;
  final String serviceName;
}
