import 'package:flutter/material.dart';

class QuickFilterItem {
  const QuickFilterItem({
    required this.label,
    required this.icon,
    required this.colors,
  });

  final String label;
  final IconData icon;
  final List<Color> colors;
}

class FeaturedListingItem {
  const FeaturedListingItem({
    required this.price,
    required this.name,
    required this.primaryTag,
    required this.secondaryTag,
    required this.icon,
    required this.colors,
    this.badgeLabel,
    this.badgeColors,
  });

  final String price;
  final String name;
  final String primaryTag;
  final String secondaryTag;
  final IconData icon;
  final List<Color> colors;
  final String? badgeLabel;
  final List<Color>? badgeColors;
}

class PortfolioStatItem {
  const PortfolioStatItem({
    required this.value,
    required this.label,
    required this.change,
    required this.icon,
    required this.colors,
  });

  final String value;
  final String label;
  final String change;
  final IconData icon;
  final List<Color> colors;
}

class ActivityItem {
  const ActivityItem({
    required this.title,
    required this.subtitle,
    required this.trailing,
    required this.time,
    required this.icon,
    required this.backgroundColor,
    this.trailingColor,
  });

  final String title;
  final String subtitle;
  final String trailing;
  final String time;
  final IconData icon;
  final Color backgroundColor;
  final Color? trailingColor;
}
