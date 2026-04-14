import 'package:buildorado/features/home/presentation/home_palette.dart';
import 'package:flutter/material.dart';

class PropertyTagRow extends StatelessWidget {
  const PropertyTagRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: const [
        _Tag(label: '4 BHK', color: HomePalette.primaryDark, background: HomePalette.lilac),
        _Tag(label: 'Ready to Move', color: Color(0xFF1D4ED8), background: HomePalette.sky),
        _Tag(label: 'RERA Approved', color: Color(0xFF166534), background: HomePalette.mint),
        _Tag(label: 'East Facing', color: Color(0xFFC2410C), background: HomePalette.peach),
      ],
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag({
    required this.label,
    required this.color,
    required this.background,
  });

  final String label;
  final Color color;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}
