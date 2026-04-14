import 'package:buildorado/features/home/presentation/home_palette.dart';
import 'package:flutter/material.dart';

class LoginStepDots extends StatelessWidget {
  const LoginStepDots({
    super.key,
    required this.activeStep,
  });

  final int activeStep;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        final isActive = index == activeStep;
        return Padding(
          padding: EdgeInsets.only(right: index == 2 ? 0 : 6),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            height: 6,
            width: isActive ? 32 : 8,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: isActive
                  ? const LinearGradient(
                      colors: [HomePalette.primary, HomePalette.cyan],
                    )
                  : null,
              color: isActive ? null : const Color(0xFFE0D7FF),
            ),
          ),
        );
      }),
    );
  }
}
