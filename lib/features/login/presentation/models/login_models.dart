import 'package:flutter/material.dart';

class WelcomeFeatureItem {
  const WelcomeFeatureItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.colors,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final List<Color> colors;
}

class LoginRoleItem {
  const LoginRoleItem({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;
}
