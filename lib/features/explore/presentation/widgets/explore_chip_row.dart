import 'package:buildorado/features/home/presentation/home_palette.dart';
import 'package:flutter/material.dart';

class ExploreChipRow extends StatelessWidget {
  const ExploreChipRow({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<String> items;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 38,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        itemBuilder: (context, index) {
          final selected = index == selectedIndex;
          return Padding(
            padding: EdgeInsets.only(right: index == items.length - 1 ? 0 : 8),
            child: GestureDetector(
              onTap: () => onSelected(index),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: selected
                      ? const LinearGradient(
                          colors: [HomePalette.primary, HomePalette.blue],
                        )
                      : null,
                  color: selected ? null : Colors.white,
                  boxShadow: selected
                      ? const [
                          BoxShadow(
                            color: Color(0x4C7C3AED),
                            blurRadius: 14,
                            offset: Offset(0, 4),
                          ),
                        ]
                      : const [
                          BoxShadow(
                            color: Color(0x147850FF),
                            blurRadius: 8,
                            offset: Offset(0, 2),
                          ),
                        ],
                ),
                child: Text(
                  items[index],
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: selected ? Colors.white : const Color(0xFF7C5CBF),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
