import 'dart:math' as math;

import 'package:buildorado/features/home/presentation/home_palette.dart';
import 'package:flutter/material.dart';

class SplashLogoMark extends StatelessWidget {
  const SplashLogoMark({super.key, required this.rotation});

  final Animation<double> rotation;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 130,
      height: 130,
      child: Stack(
        alignment: Alignment.center,
        children: [
          RotationTransition(
            turns: rotation,
            child: Container(
              width: 162,
              height: 162,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0x4D7C3AED)),
              ),
            ),
          ),
          RotationTransition(
            turns: ReverseAnimation(rotation),
            child: Container(
              width: 146,
              height: 146,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0x4006B6D4)),
              ),
            ),
          ),
          Container(
            width: 110,
            height: 110,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF1A0050), Color(0xFF0D1A3A), Color(0xFF001A2E)],
              ),
              border: Border.all(color: const Color(0x807C3AED), width: 1.5),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x667C3AED),
                  blurRadius: 40,
                ),
                BoxShadow(
                  color: Color(0x3306B6D4),
                  blurRadius: 80,
                ),
              ],
            ),
            child: CustomPaint(
              painter: _SplashGlyphPainter(),
            ),
          ),
        ],
      ),
    );
  }
}

class _SplashGlyphPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final gradient = const LinearGradient(
      colors: [Color(0xFFC4B5FD), HomePalette.primary, HomePalette.cyan],
    );

    final stroke = Paint()
      ..shader = gradient.createShader(Offset.zero & size)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeJoin = StrokeJoin.round;

    final thinStroke = Paint()
      ..shader = gradient.createShader(Offset.zero & size)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    final fill = Paint()
      ..shader = gradient.createShader(Offset.zero & size)
      ..style = PaintingStyle.fill;

    final softFill = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0x9906B6D4), Color(0x4D7C3AED)],
      ).createShader(Offset.zero & size)
      ..style = PaintingStyle.fill;

    const outerRadius = 34.0;
    final starPoints = List.generate(8, (index) {
      final angle = -math.pi / 2 + (math.pi / 4 * index);
      return Offset(
        center.dx + math.cos(angle) * outerRadius,
        center.dy + math.sin(angle) * outerRadius,
      );
    });

    for (final point in starPoints) {
      final vector = point - center;
      final dir = vector / vector.distance;
      final base = center + dir * 23;
      final left = Offset(-dir.dy, dir.dx);
      final path = Path()
        ..moveTo(point.dx, point.dy)
        ..lineTo(base.dx + left.dx * 6, base.dy + left.dy * 6)
        ..lineTo(base.dx, base.dy)
        ..lineTo(base.dx - left.dx * 6, base.dy - left.dy * 6)
        ..close();
      canvas.drawPath(path, fill);
    }

    canvas.drawCircle(center, 30, stroke);

    final diamond = Path()
      ..moveTo(center.dx, center.dy - 30)
      ..lineTo(center.dx + 22, center.dy)
      ..lineTo(center.dx, center.dy + 30)
      ..lineTo(center.dx - 22, center.dy)
      ..close();
    canvas.drawPath(diamond, thinStroke);

    final octagon = Path();
    for (var i = 0; i < 8; i++) {
      final angle = -math.pi / 2 + (math.pi / 4 * i);
      final point = Offset(
        center.dx + math.cos(angle) * 22,
        center.dy + math.sin(angle) * 22,
      );
      if (i == 0) {
        octagon.moveTo(point.dx, point.dy);
      } else {
        octagon.lineTo(point.dx, point.dy);
      }
    }
    octagon.close();
    canvas.drawPath(octagon, thinStroke);

    final innerDrop = Path()
      ..moveTo(center.dx, center.dy - 22)
      ..cubicTo(center.dx - 12, center.dy - 16, center.dx - 18, center.dy - 8, center.dx - 18, center.dy)
      ..cubicTo(center.dx - 18, center.dy + 10, center.dx - 10, center.dy + 18, center.dx, center.dy + 22)
      ..cubicTo(center.dx + 10, center.dy + 18, center.dx + 18, center.dy + 10, center.dx + 18, center.dy)
      ..cubicTo(center.dx + 18, center.dy - 8, center.dx + 12, center.dy - 16, center.dx, center.dy - 22)
      ..close();
    canvas.drawPath(innerDrop, softFill);

    canvas.drawCircle(center, 8, fill);
    canvas.drawCircle(
      center,
      4,
      Paint()..color = Colors.white.withValues(alpha: .6),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
