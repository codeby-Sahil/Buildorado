import 'package:buildorado/features/home/presentation/home_palette.dart';
import 'package:flutter/material.dart';

class SplashLoaderSection extends StatelessWidget {
  const SplashLoaderSection({
    super.key,
    required this.progress,
  });

  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 120,
          height: 2,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: .1),
            borderRadius: BorderRadius.circular(2),
          ),
          child: Align(
            alignment: Alignment.centerLeft,
            child: AnimatedBuilder(
              animation: progress,
              builder: (context, child) {
                return FractionallySizedBox(
                  widthFactor: Curves.easeInOut.transform(progress.value),
                  child: child,
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2),
                  gradient: const LinearGradient(
                    colors: [HomePalette.primary, HomePalette.cyan],
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'LOADING YOUR DASHBOARD...',
          style: TextStyle(
            fontSize: 10,
            letterSpacing: 2,
            fontWeight: FontWeight.w500,
            color: Colors.white.withValues(alpha: .3),
          ),
        ),
      ],
    );
  }
}
