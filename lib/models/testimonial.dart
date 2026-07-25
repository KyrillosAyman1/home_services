import 'package:flutter/material.dart';

class Testimonial {
  const Testimonial({
    required this.name,
    required this.location,
    required this.rating,
    required this.review,
    required this.service,
    required this.initials,
    required this.colors,
  });

  final String name;
  final String location;
  final int rating;
  final String review;
  final String service;
  final String initials;
  final List<Color> colors;
}
