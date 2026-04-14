import 'package:flutter/material.dart';

class StatsStatusItem {
  const StatsStatusItem({
    required this.value,
    required this.label,
    required this.color,
    this.showDot = true,
  });

  final String value;
  final String label;
  final Color color;
  final bool showDot;
}

class LeadFunnelItem {
  const LeadFunnelItem({
    required this.label,
    required this.count,
    required this.percent,
    required this.colors,
  });

  final String label;
  final String count;
  final String percent;
  final List<Color> colors;
}

class PriceMovementItem {
  const PriceMovementItem({
    required this.name,
    required this.area,
    required this.oldPrice,
    required this.newPrice,
    required this.delta,
    required this.isRise,
    required this.icon,
    required this.iconBackground,
  });

  final String name;
  final String area;
  final String oldPrice;
  final String newPrice;
  final String delta;
  final bool isRise;
  final IconData icon;
  final Color iconBackground;
}

class ReviewItem {
  const ReviewItem({
    required this.initials,
    required this.name,
    required this.review,
    required this.ratingText,
    required this.avatarColors,
  });

  final String initials;
  final String name;
  final String review;
  final String ratingText;
  final List<Color> avatarColors;
}

class ReminderItem {
  const ReminderItem({
    required this.name,
    required this.subtitle,
    required this.days,
    required this.status,
    required this.color,
    required this.icon,
    required this.iconBackground,
  });

  final String name;
  final String subtitle;
  final String days;
  final String status;
  final Color color;
  final IconData icon;
  final Color iconBackground;
}

class DemandZoneItem {
  const DemandZoneItem({
    required this.rank,
    required this.area,
    required this.level,
    required this.widthFactor,
    required this.colors,
  });

  final String rank;
  final String area;
  final String level;
  final double widthFactor;
  final List<Color> colors;
}

class RedevelopmentItem {
  const RedevelopmentItem({
    required this.name,
    required this.area,
    required this.progressText,
    required this.progress,
    required this.status,
    required this.statusBackground,
    required this.statusColor,
    required this.icon,
    required this.iconBackground,
  });

  final String name;
  final String area;
  final String progressText;
  final double progress;
  final String status;
  final Color statusBackground;
  final Color statusColor;
  final IconData icon;
  final Color iconBackground;
}
