import 'package:buildorado/features/home/presentation/home_palette.dart';
import 'package:buildorado/features/home/presentation/models/home_dashboard_models.dart';
import 'package:flutter/material.dart';

class HomeQuickFilterRow extends StatelessWidget {
  const HomeQuickFilterRow({super.key, required this.items});

  final List<QuickFilterItem> items;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 78,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return Padding(
            padding: EdgeInsets.only(right: index == items.length - 1 ? 0 : 10),
            child: Column(
              children: [
                Container(
                  height: 52,
                  width: 52,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: item.colors,
                    ),
                  ),
                  child: Icon(
                    item.icon,
                    size: 24,
                    color: HomePalette.textPrimary.withValues(alpha: 0.82),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  item.label,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF6B5B9E),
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
