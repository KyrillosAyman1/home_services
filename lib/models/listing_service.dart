import 'package:flutter/material.dart';

class ListingService {
  const ListingService({
    required this.name,
    required this.description,
    required this.rating,
    required this.reviews,
    required this.price,
    required this.duration,
    required this.colors,
    required this.imageUrl,
    this.tag,
  });

  final String name;
  final String description;
  final double rating;
  final int reviews;
  final String price;
  final String duration;
  final List<Color> colors;
  final String imageUrl;
  final String? tag;
}
