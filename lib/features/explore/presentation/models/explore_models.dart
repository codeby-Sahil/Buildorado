import 'package:flutter/material.dart';

class ExploreInsightItem {
  const ExploreInsightItem({
    required this.icon,
    required this.value,
    required this.label,
    required this.colors,
  });

  final IconData icon;
  final String value;
  final String label;
  final List<Color> colors;
}

class ExploreListingItem {
  const ExploreListingItem({
    required this.price,
    required this.name,
    required this.tags,
    required this.rating,
    required this.reviewCount,
    required this.icon,
    required this.colors,
    this.badgeLabel,
    this.badgeColors,
  });

  final String price;
  final String name;
  final List<String> tags;
  final String rating;
  final String reviewCount;
  final IconData icon;
  final List<Color> colors;
  final String? badgeLabel;
  final List<Color>? badgeColors;
}

class ExploreMapPinItem {
  const ExploreMapPinItem({
    required this.price,
    required this.leftFactor,
    required this.topFactor,
    required this.colors,
    this.outlined = false,
  });

  final String price;
  final double leftFactor;
  final double topFactor;
  final List<Color> colors;
  final bool outlined;
}
