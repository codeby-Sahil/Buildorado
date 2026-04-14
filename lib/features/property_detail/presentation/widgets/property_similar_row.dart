import 'package:buildorado/features/home/presentation/home_palette.dart';
import 'package:buildorado/features/property_detail/presentation/models/property_detail_models.dart';
import 'package:flutter/material.dart';

class PropertySimilarRow extends StatelessWidget {
  const PropertySimilarRow({super.key, required this.items});

  final List<SimilarPropertyItem> items;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 138,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return Container(
            width: 140,
            margin: EdgeInsets.only(right: index == items.length - 1 ? 0 : 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x177850FF),
                  blurRadius: 12,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 80,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
                    gradient: LinearGradient(colors: item.colors),
                  ),
                  child: Center(
                    child: Icon(
                      item.icon,
                      size: 28,
                      color: HomePalette.textPrimary.withValues(alpha: 0.8),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.price,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: HomePalette.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 1),
                      Text(
                        item.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          color: HomePalette.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
