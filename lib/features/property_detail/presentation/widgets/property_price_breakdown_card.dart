import 'package:buildorado/features/home/presentation/home_palette.dart';
import 'package:buildorado/features/property_detail/presentation/models/property_detail_models.dart';
import 'package:flutter/material.dart';

class PropertyPriceBreakdownCard extends StatelessWidget {
  const PropertyPriceBreakdownCard({super.key, required this.items});

  final List<PriceBreakdownItem> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x147850FF),
            blurRadius: 16,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: items
            .map((item) => _BreakdownRow(item: item, isLast: item == items.last))
            .toList(),
      ),
    );
  }
}

class _BreakdownRow extends StatelessWidget {
  const _BreakdownRow({required this.item, required this.isLast});

  final PriceBreakdownItem item;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final labelStyle = TextStyle(
      fontSize: item.isTotal ? 13 : 12,
      fontWeight: item.isTotal ? FontWeight.w700 : FontWeight.w500,
      color: item.isTotal ? HomePalette.textPrimary : HomePalette.textSecondary,
    );

    final valueWidget = item.isTotal
        ? ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [HomePalette.primary, HomePalette.cyan],
            ).createShader(bounds),
            child: Text(
              item.value,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
          )
        : Text(
            item.value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: HomePalette.textPrimary,
            ),
          );

    return Container(
      padding: EdgeInsets.only(top: 8, bottom: isLast ? 0 : 8),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : const Border(
                bottom: BorderSide(color: HomePalette.divider),
              ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(item.label, style: labelStyle),
          valueWidget,
        ],
      ),
    );
  }
}
