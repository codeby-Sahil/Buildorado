import 'package:buildorado/core/constants/app_radii.dart';
import 'package:buildorado/core/constants/app_spacing.dart';
import 'package:buildorado/features/home/presentation/home_palette.dart';
import 'package:flutter/material.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Current location',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: HomePalette.textSecondary,
                ),
              ),
              SizedBox(height: 2),
              Row(
                children: [
                  Icon(Icons.location_on_rounded, size: 14, color: HomePalette.primary),
                  SizedBox(width: 4),
                  Text(
                    'Pune, Maharashtra',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: HomePalette.textPrimary,
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(Icons.keyboard_arrow_down_rounded, size: 16, color: HomePalette.primary),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        _SquareIconButton(
          icon: Icons.notifications_none_rounded,
          showDot: true,
        ),
        const SizedBox(width: 10),
        Container(
          height: 42,
          width: 42,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadii.sm),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [HomePalette.primary, HomePalette.cyan],
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x4D7C3AED),
                blurRadius: 14,
                offset: Offset(0, 4),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: const Text(
            'AK',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}

class _SquareIconButton extends StatelessWidget {
  const _SquareIconButton({required this.icon, this.showDot = false});

  final IconData icon;
  final bool showDot;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 42,
      width: 42,
      decoration: BoxDecoration(
        color: HomePalette.surface,
        borderRadius: BorderRadius.circular(AppRadii.sm),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A7850FF),
            blurRadius: 12,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Stack(
        children: [
          Center(
            child: Icon(icon, size: 18, color: HomePalette.textPrimary),
          ),
          if (showDot)
            Positioned(
              top: 9,
              right: 10,
              child: Container(
                height: 7,
                width: 7,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [HomePalette.orange, HomePalette.red],
                  ),
                  border: Border.all(color: HomePalette.background, width: 1.5),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
