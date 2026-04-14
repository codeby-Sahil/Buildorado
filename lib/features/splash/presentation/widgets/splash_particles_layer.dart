import 'package:buildorado/features/splash/presentation/models/splash_models.dart';
import 'package:flutter/material.dart';

class SplashParticlesLayer extends StatelessWidget {
  const SplashParticlesLayer({
    super.key,
    required this.particles,
  });

  final List<SplashParticleModel> particles;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: particles.map((particle) => _Particle(model: particle)).toList(),
    );
  }
}

class _Particle extends StatefulWidget {
  const _Particle({required this.model});

  final SplashParticleModel model;

  @override
  State<_Particle> createState() => _ParticleState();
}

class _ParticleState extends State<_Particle>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.model.duration,
    );
    Future<void>.delayed(widget.model.delay, () {
      if (mounted) {
        _controller.repeat();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final t = _controller.value;
          final opacity = t < .1
              ? t * 10
              : t > .9
                  ? (1 - t) * 10
                  : .5;
          final dy = -120 * t;
          final scale = .6 + (.9 * t);

          return Transform.translate(
            offset: Offset(0, dy),
            child: Align(
              alignment: Alignment(
                widget.model.leftFactor * 2 - 1,
                widget.model.topFactor * 2 - 1,
              ),
              child: Opacity(
                opacity: opacity,
                child: Transform.scale(scale: scale, child: child),
              ),
            ),
          );
        },
        child: Container(
          width: widget.model.size,
          height: widget.model.size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: widget.model.color,
          ),
        ),
      ),
    );
  }
}
