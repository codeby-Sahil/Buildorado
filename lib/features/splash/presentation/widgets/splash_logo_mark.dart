import 'package:buildorado/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class SplashLogo extends StatelessWidget {
  const SplashLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90,
      height: 90,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          colors: [Color(0xFFFFFDF6), Color(0xFFFEF5E0)],
        ),
        border: Border.all(color: AppColors.gold.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(color: AppColors.gold.withOpacity(0.2), blurRadius: 20),
        ],
      ),
      child: const Icon(
        Icons.star, // simplified from SVG (clean static)
        color: AppColors.gold,
        size: 40,
      ),
    );
  }
}
