import 'package:flutter/material.dart';

class ProfileStatItem {
  const ProfileStatItem({
    required this.value,
    required this.label,
  });

  final String value;
  final String label;
}

class ProfileMenuItemData {
  const ProfileMenuItemData({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.colors,
    this.badge,
    this.badgeColors,
    this.hasChevron = true,
    this.toggleValue,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final List<Color> colors;
  final String? badge;
  final List<Color>? badgeColors;
  final bool hasChevron;
  final bool? toggleValue;
}

class EditProfileFieldData {
  const EditProfileFieldData({
    required this.label,
    required this.icon,
    required this.value,
  });

  final String label;
  final IconData icon;
  final String value;
}
