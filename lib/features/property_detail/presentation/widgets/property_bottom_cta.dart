import 'package:buildorado/features/home/presentation/home_palette.dart';
import 'package:flutter/material.dart';

class PropertyBottomCta extends StatelessWidget {
  const PropertyBottomCta({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Color(0x1A7850FF),
            blurRadius: 20,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: [
          const _SmallCtaButton(
            icon: Icons.favorite_border_rounded,
            background: Color(0xFFF3EEFF),
            iconColor: HomePalette.primary,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: const LinearGradient(
                  colors: [HomePalette.primary, HomePalette.blue],
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x527C3AED),
                    blurRadius: 20,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Book Site Visit',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: 8),
                  Icon(Icons.arrow_forward_rounded, size: 18, color: Colors.white),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          const _SmallCtaButton(
            icon: Icons.share_rounded,
            background: Color(0xFFF0F9FF),
            iconColor: HomePalette.blue,
          ),
        ],
      ),
    );
  }
}

class _SmallCtaButton extends StatelessWidget {
  const _SmallCtaButton({
    required this.icon,
    required this.background,
    required this.iconColor,
  });

  final IconData icon;
  final Color background;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: 50,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Icon(icon, size: 22, color: iconColor),
    );
  }
}
