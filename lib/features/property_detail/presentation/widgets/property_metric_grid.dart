import 'package:buildorado/features/home/presentation/home_palette.dart';
import 'package:buildorado/features/property_detail/presentation/models/property_detail_models.dart';
import 'package:flutter/material.dart';

class PropertyMetricGrid extends StatelessWidget {
  const PropertyMetricGrid({super.key, required this.items});

  final List<PropertyMetricItem> items;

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
        mainAxisExtent: 88,
      ),
      itemBuilder: (context, index) => _MetricCard(item: items[index]),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({required this.item});

  final PropertyMetricItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x147850FF),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(item.icon, size: 20, color: HomePalette.primary),
          const SizedBox(height: 5),
          Text(
            item.value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: HomePalette.textPrimary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            item.label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w500,
              color: HomePalette.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
