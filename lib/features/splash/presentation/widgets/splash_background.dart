import 'package:buildorado/features/splash/presentation/models/splash_models.dart';
import 'package:buildorado/features/splash/presentation/widgets/splash_particles_layer.dart';
import 'package:flutter/material.dart';

class SplashBackground extends StatelessWidget {
  const SplashBackground({
    super.key,
    required this.orbs,
    required this.rays,
    required this.particles,
  });

  final List<SplashOrbModel> orbs;
  final List<SplashRayModel> rays;
  final List<SplashParticleModel> particles;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ...orbs.map(
          (orb) => Positioned(
            top: orb.top,
            left: orb.left,
            right: orb.right,
            bottom: orb.bottom,
            child: _Orb(size: orb.size, colors: orb.colors),
          ),
        ),
        CustomPaint(
          size: Size.infinite,
          painter: _RayPainter(rays: rays),
        ),
        Positioned.fill(
          child: SplashParticlesLayer(particles: particles),
        ),
      ],
    );
  }
}

class _Orb extends StatelessWidget {
  const _Orb({required this.size, required this.colors});

  final double size;
  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: colors,
          stops: const [0, .5, .7],
        ),
      ),
    );
  }
}

class _RayPainter extends CustomPainter {
  const _RayPainter({required this.rays});

  final List<SplashRayModel> rays;

  @override
  void paint(Canvas canvas, Size size) {
    final centerX = size.width / 2;

    for (final ray in rays) {
      final endX = size.width * ray.endXFactor;
      final path = Path()
        ..moveTo(centerX - ray.width / 2, 0)
        ..lineTo(centerX + ray.width / 2, 0)
        ..lineTo(endX + ray.width / 2, size.height * ray.endYFactor)
        ..lineTo(endX - ray.width / 2, size.height * ray.endYFactor)
        ..close();

      canvas.drawPath(
        path,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [ray.color, Colors.transparent],
          ).createShader(Rect.fromLTWH(0, 0, size.width, size.height)),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
