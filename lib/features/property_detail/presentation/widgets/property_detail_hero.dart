import 'package:buildorado/features/home/presentation/home_palette.dart';
import 'package:flutter/material.dart';

class PropertyDetailHero extends StatelessWidget {
  const PropertyDetailHero({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 280,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFDDD6FE), Color(0xFFA5B4FC), Color(0xFF7DD3FC)],
              ),
            ),
            child: const Center(
              child: Icon(
                Icons.apartment_rounded,
                size: 88,
                color: Color(0xCCFFFFFF),
              ),
            ),
          ),
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x520A051E),
                  Colors.transparent,
                  Color(0x8C0A051E),
                ],
                stops: [0, 0.45, 1],
              ),
            ),
          ),
          Positioned(
            top: 16,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    colors: [HomePalette.red, HomePalette.orange],
                  ),
                ),
                child: const Text(
                  'HOT DEAL',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: 16,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _GlassIconButton(
                  icon: Icons.arrow_back_rounded,
                  onTap: () => Navigator.of(context).maybePop(),
                ),
                const Row(
                  children: [
                    _GlassIconButton(icon: Icons.favorite_border_rounded),
                    SizedBox(width: 10),
                    _GlassIconButton(icon: Icons.share_rounded),
                  ],
                ),
              ],
            ),
          ),
          const Positioned(
            bottom: 14,
            left: 0,
            right: 0,
            child: _HeroDots(),
          ),
          Positioned(
            bottom: 14,
            right: 18,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                '1 / 4',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GlassIconButton extends StatelessWidget {
  const _GlassIconButton({required this.icon, this.onTap});

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 38,
        width: 38,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.22),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
        ),
        child: Icon(icon, size: 18, color: Colors.white),
      ),
    );
  }
}

class _HeroDots extends StatelessWidget {
  const _HeroDots();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        _Dot(active: true),
        SizedBox(width: 5),
        _Dot(),
        SizedBox(width: 5),
        _Dot(),
        SizedBox(width: 5),
        _Dot(),
      ],
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({this.active = false});

  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 6,
      width: active ? 18 : 6,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: active ? Colors.white : Colors.white.withValues(alpha: 0.45),
      ),
    );
  }
}
