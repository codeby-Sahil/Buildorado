import 'package:flutter/material.dart';

class PropertyMetricItem {
  const PropertyMetricItem({
    required this.icon,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final String value;
  final String label;
}

class PropertyAmenityItem {
  const PropertyAmenityItem({
    required this.icon,
    required this.label,
    required this.backgroundColor,
  });

  final IconData icon;
  final String label;
  final Color backgroundColor;
}

class PriceBreakdownItem {
  const PriceBreakdownItem({
    required this.label,
    required this.value,
    this.isTotal = false,
  });

  final String label;
  final String value;
  final bool isTotal;
}

class SimilarPropertyItem {
  const SimilarPropertyItem({
    required this.icon,
    required this.price,
    required this.name,
    required this.colors,
  });

  final IconData icon;
  final String price;
  final String name;
  final List<Color> colors;
}
