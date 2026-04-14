import 'package:buildorado/core/theme/app_colors.dart';
import 'package:buildorado/features/splash/presentation/widgets/splash_background.dart';
import 'package:buildorado/features/splash/presentation/widgets/splash_loader_section.dart';
import 'package:buildorado/features/splash/presentation/widgets/splash_logo_mark.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final data = SplashModel(
      appName: "BUILDORADO",
      subtitle: "Real Estate Platform",
      tagline: "Find · Own · Thrive",
      loadingText: "Loading your dashboard",
    );

    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, '/login');
    });
    return Scaffold(
      body: Stack(
        children: [
          const SplashBackground(),

          // CENTER CONTENT
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SplashLogo(),
                const SizedBox(height: 30),

                Text(
                  data.appName,
                  style: const TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 6,
                    color: AppColors.primaryDark,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  data.subtitle,
                  style: TextStyle(
                    fontSize: 11,
                    letterSpacing: 3,
                    color: AppColors.primaryDark.withOpacity(0.6),
                    fontStyle: FontStyle.italic,
                  ),
                ),

                const SizedBox(height: 20),

                Container(
                  height: 35,
                  width: 1,
                  color: AppColors.gold.withOpacity(0.3),
                ),

                const SizedBox(height: 16),

                Text(
                  data.tagline,
                  style: TextStyle(
                    fontSize: 10,
                    letterSpacing: 2,
                    color: AppColors.primaryDark.withOpacity(0.5),
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),

          // LOADER
          const Positioned(
            bottom: 50,
            left: 0,
            right: 0,
            child: Center(child: SplashLoader()),
          ),
        ],
      ),
    );
  }
}

class SplashModel {
  final String appName;
  final String subtitle;
  final String tagline;
  final String loadingText;

  SplashModel({
    required this.appName,
    required this.subtitle,
    required this.tagline,
    required this.loadingText,
  });
}
