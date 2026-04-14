import 'package:buildorado/core/constants/app_spacing.dart';
import 'package:buildorado/features/home/presentation/home_palette.dart';
import 'package:flutter/material.dart';

class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(
        color: HomePalette.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A7850FF),
            blurRadius: 16,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: const Row(
        children: [
          Icon(Icons.search_rounded, size: 18, color: HomePalette.primary),
          SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              'Search city, area, project name...',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: HomePalette.textMuted,
              ),
            ),
          ),
          SizedBox(
            height: 22,
            child: VerticalDivider(color: Color(0xFFE8E0F8), thickness: 1),
          ),
          SizedBox(width: AppSpacing.sm),
          Icon(Icons.tune_rounded, size: 18, color: HomePalette.primary),
        ],
      ),
    );
  }
}
