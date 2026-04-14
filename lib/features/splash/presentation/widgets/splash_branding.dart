import 'package:buildorado/features/home/presentation/home_palette.dart';
import 'package:buildorado/features/splash/presentation/widgets/splash_logo_mark.dart';
import 'package:flutter/material.dart';

class SplashBranding extends StatelessWidget {
  const SplashBranding({
    super.key,
    required this.rotation,
    required this.glowAnimation,
  });

  final Animation<double> rotation;
  final Animation<double> glowAnimation;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        AnimatedBuilder(
          animation: glowAnimation,
          builder: (context, child) {
            final opacity = ((glowAnimation.value - .95) / .15).clamp(.6, 1.0);
            return Transform.scale(
              scale: glowAnimation.value,
              child: Opacity(opacity: opacity, child: child),
            );
          },
          child: Container(
            width: 200,
            height: 200,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  Color(0x807C3AED),
                  Color(0x4D06B6D4),
                  Colors.transparent,
                ],
                stops: [0, .4, .7],
              ),
            ),
          ),
        ),
        Transform.translate(
          offset: const Offset(0, -6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SplashLogoMark(rotation: rotation),
              const SizedBox(height: 28),
              ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [
                    Colors.white,
                    Color(0xFFC4B5FD),
                    HomePalette.primary,
                    HomePalette.cyan,
                  ],
                ).createShader(bounds),
                child: const Text(
                  'BUILDORO',
                  style: TextStyle(
                    fontSize: 38,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 3,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'REAL ESTATE PLATFORM',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 5,
                  color: Colors.white.withValues(alpha: .45),
                ),
              ),
              Container(
                width: 60,
                height: 1,
                margin: const EdgeInsets.symmetric(vertical: 20),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      Color(0x997C3AED),
                      Color(0x9906B6D4),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
              Text(
                'Find · Invest · Grow',
                style: TextStyle(
                  fontSize: 13,
                  letterSpacing: 1.5,
                  fontWeight: FontWeight.w400,
                  color: Colors.white.withValues(alpha: .5),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
