import 'package:buildorado/features/home/presentation/home_palette.dart';
import 'package:buildorado/features/property_detail/presentation/models/property_detail_models.dart';
import 'package:flutter/material.dart';

class PropertyAmenitiesGrid extends StatelessWidget {
  const PropertyAmenitiesGrid({super.key, required this.items});

  final List<PropertyAmenityItem> items;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        mainAxisExtent: 92,
      ),
      itemBuilder: (context, index) => _AmenityCard(item: items[index]),
    );
  }
}

class _AmenityCard extends StatelessWidget {
  const _AmenityCard({required this.item});

  final PropertyAmenityItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x127850FF),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 36,
            width: 36,
            decoration: BoxDecoration(
              color: item.backgroundColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(item.icon, size: 18, color: HomePalette.textPrimary),
          ),
          const SizedBox(height: 6),
          Text(
            item.label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w600,
              color: Color(0xFF6B5B9E),
            ),
          ),
        ],
      ),
    );
  }
}
