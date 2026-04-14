import 'package:buildorado/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class SplashLoader extends StatelessWidget {
  const SplashLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: 80,
          child: LinearProgressIndicator(
            minHeight: 2,
            backgroundColor: AppColors.gold.withOpacity(0.2),
            valueColor: const AlwaysStoppedAnimation(AppColors.gold),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          "Loading your dashboard",
          style: TextStyle(
            fontSize: 10,
            letterSpacing: 2,
            color: AppColors.primaryDark.withOpacity(0.5),
            fontStyle: FontStyle.italic,
          ),
        ),
      ],
    );
  }
}
