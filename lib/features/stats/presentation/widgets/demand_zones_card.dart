import 'package:buildorado/features/home/presentation/home_palette.dart';
import 'package:buildorado/features/stats/presentation/models/stats_models.dart';
import 'package:flutter/material.dart';

class DemandZonesCard extends StatelessWidget {
  const DemandZonesCard({
    super.key,
    required this.items,
  });

  final List<DemandZoneItem> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x177850FF),
            blurRadius: 14,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            height: 130,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFE0D7FF), Color(0xFFC7F0FB)],
              ),
            ),
            child: Stack(
              children: const [
                _HeatBlob(left: .18, top: .2, size: 80, color: Color(0x40EF4444)),
                _HeatBlob(left: .50, top: .30, size: 60, color: Color(0x33F97316)),
                _HeatBlob(left: .72, top: .50, size: 50, color: Color(0x2E7C3AED)),
                _ZonePin(left: .26, top: .38, label: 'Baner', color: Color(0xFFEF4444)),
                _ZonePin(left: .54, top: .42, label: 'Hinjewadi', color: Color(0xFFF97316)),
                _ZonePin(left: .76, top: .55, label: 'Kharadi', color: HomePalette.primary),
                _ZonePin(left: .40, top: .70, label: 'Wakad', color: HomePalette.blue),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ...items.map((item) => _DemandRow(item: item)),
        ],
      ),
    );
  }
}

class _DemandRow extends StatelessWidget {
  const _DemandRow({required this.item});

  final DemandZoneItem item;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Row(
        children: [
          SizedBox(
            width: 16,
            child: Text(
              item.rank,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: HomePalette.textSecondary,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              item.area,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: HomePalette.textPrimary,
              ),
            ),
          ),
          Container(
            width: 90,
            height: 6,
            decoration: BoxDecoration(
              color: HomePalette.lilac,
              borderRadius: BorderRadius.circular(3),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: item.widthFactor,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(3),
                  gradient: LinearGradient(colors: item.colors),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 34,
            child: Text(
              item.level,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: item.colors.first,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeatBlob extends StatelessWidget {
  const _HeatBlob({
    required this.left,
    required this.top,
    required this.size,
    required this.color,
  });

  final double left;
  final double top;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left * 260,
      top: top * 100,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
        ),
      ),
    );
  }
}

class _ZonePin extends StatelessWidget {
  const _ZonePin({
    required this.left,
    required this.top,
    required this.label,
    required this.color,
  });

  final double left;
  final double top;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left * 300,
      top: top * 110,
      child: Transform.translate(
        offset: const Offset(-16, -12),
        child: Column(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color,
                border: Border.all(color: Colors.white, width: 2),
              ),
            ),
            const SizedBox(height: 2),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: .92),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  color: HomePalette.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
