import 'package:flutter/material.dart';

class SplashOrbModel {
  const SplashOrbModel({
    required this.size,
    required this.colors,
    this.top,
    this.left,
    this.right,
    this.bottom,
  });

  final double size;
  final List<Color> colors;
  final double? top;
  final double? left;
  final double? right;
  final double? bottom;
}

class SplashRayModel {
  const SplashRayModel({
    required this.endXFactor,
    required this.color,
    required this.width,
    required this.endYFactor,
  });

  final double endXFactor;
  final Color color;
  final double width;
  final double endYFactor;
}

class SplashParticleModel {
  const SplashParticleModel({
    required this.leftFactor,
    required this.topFactor,
    required this.size,
    required this.duration,
    required this.delay,
    required this.color,
  });

  final double leftFactor;
  final double topFactor;
  final double size;
  final Duration duration;
  final Duration delay;
  final Color color;
}
