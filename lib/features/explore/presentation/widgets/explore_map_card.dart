import 'package:buildorado/features/explore/presentation/models/explore_models.dart';
import 'package:buildorado/features/home/presentation/home_palette.dart';
import 'package:flutter/material.dart';

class ExploreMapCard extends StatelessWidget {
  const ExploreMapCard({
    super.key,
    required this.pins,
  });

  final List<ExploreMapPinItem> pins;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 195,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        boxShadow: const [
          BoxShadow(
            color: Color(0x297850FF),
            blurRadius: 28,
            offset: Offset(0, 8),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFDDD6FE), Color(0xFFBFDBFE), Color(0xFFA5F3FC)],
              ),
            ),
          ),
          const _GridOverlay(),
          const _RoadLines(),
          ...pins.map(
            (pin) => Positioned(
              left: pin.leftFactor * 320,
              top: pin.topFactor * 160,
              child: _MapPin(item: pin),
            ),
          ),
          Positioned(
            left: 12,
            right: 12,
            bottom: 10,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.92),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.location_on_rounded, size: 14, color: HomePalette.primary),
                      SizedBox(width: 5),
                      Text(
                        'Pune, Maharashtra',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: HomePalette.primary,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.92),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'Full Map >',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: HomePalette.textPrimary,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                const Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _ZoomButton(label: '+'),
                    SizedBox(height: 4),
                    _ZoomButton(label: '-'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MapPin extends StatelessWidget {
  const _MapPin({required this.item});

  final ExploreMapPinItem item;

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: const Offset(-20, -28),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: item.outlined ? null : LinearGradient(colors: item.colors),
              color: item.outlined ? Colors.white : null,
              border: item.outlined
                  ? Border.all(color: HomePalette.primary, width: 2)
                  : null,
              boxShadow: const [
                BoxShadow(
                  color: Color(0x24000000),
                  blurRadius: 12,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Text(
              item.price,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: item.outlined ? HomePalette.primary : Colors.white,
              ),
            ),
          ),
          Container(
            width: 2,
            height: 9,
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Container(
            width: 5,
            height: 5,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.black.withValues(alpha: 0.18),
            ),
          ),
        ],
      ),
    );
  }
}

class _GridOverlay extends StatelessWidget {
  const _GridOverlay();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _GridPainter(),
      child: const SizedBox.expand(),
    );
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paintA = Paint()
      ..color = const Color(0x0D7C3AED)
      ..strokeWidth = 1;
    final paintB = Paint()
      ..color = const Color(0x0D06B6D4)
      ..strokeWidth = 1;

    for (double y = 0; y < size.height; y += 38) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paintA);
    }
    for (double x = 0; x < size.width; x += 38) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paintB);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _RoadLines extends StatelessWidget {
  const _RoadLines();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _RoadPainter(),
      child: const SizedBox.expand(),
    );
  }
}

class _RoadPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final roadA = Paint()
      ..color = const Color(0x297C3AED)
      ..strokeWidth = 9
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final roadB = Paint()
      ..color = const Color(0x2106B6D4)
      ..strokeWidth = 5
      ..style = PaintingStyle.stroke;

    final p1 = Path()
      ..moveTo(0, size.height * .49)
      ..quadraticBezierTo(size.width * .26, size.height * .33, size.width * .52, size.height * .49)
      ..quadraticBezierTo(size.width * .76, size.height * .60, size.width, size.height * .44);
    canvas.drawPath(p1, roadA);

    final p2 = Path()
      ..moveTo(size.width * .14, 0)
      ..quadraticBezierTo(size.width * .20, size.height * .48, size.width * .24, size.height);
    canvas.drawPath(p2, roadB);

    final p3 = Path()
      ..moveTo(size.width * .49, 0)
      ..quadraticBezierTo(size.width * .55, size.height * .48, size.width * .47, size.height);
    canvas.drawPath(p3, roadB);

    final p4 = Path()
      ..moveTo(0, size.height * .69)
      ..quadraticBezierTo(size.width * .5, size.height * .58, size.width, size.height * .69);
    canvas.drawPath(
      p4,
      Paint()
        ..color = const Color(0x177C3AED)
        ..strokeWidth = 4
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ZoomButton extends StatelessWidget {
  const _ZoomButton({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(9),
      ),
      alignment: Alignment.center,
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: HomePalette.primary,
        ),
      ),
    );
  }
}
