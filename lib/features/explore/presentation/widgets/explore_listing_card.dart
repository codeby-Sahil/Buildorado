import 'package:buildorado/features/explore/presentation/models/explore_models.dart';
import 'package:buildorado/features/home/presentation/home_palette.dart';
import 'package:flutter/material.dart';

class ExploreListingCard extends StatelessWidget {
  const ExploreListingCard({
    super.key,
    required this.item,
    this.onTap,
  });

  final ExploreListingItem item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Color(0x177850FF),
              blurRadius: 18,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 108,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                gradient: LinearGradient(colors: item.colors),
              ),
              child: Stack(
                children: [
                  Center(
                    child: Icon(
                      item.icon,
                      size: 36,
                      color: HomePalette.textPrimary.withValues(alpha: .8),
                    ),
                  ),
                  if (item.badgeLabel != null && item.badgeColors != null)
                    Positioned(
                      top: 7,
                      left: 7,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          gradient: LinearGradient(colors: item.badgeColors!),
                        ),
                        child: Text(
                          item.badgeLabel!,
                          style: const TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  Positioned(
                    top: 7,
                    right: 7,
                    child: Container(
                      width: 27,
                      height: 27,
                      decoration: const BoxDecoration(
                        color: Color(0xE0FFFFFF),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.favorite_border_rounded,
                        size: 13,
                        color: HomePalette.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(11, 9, 11, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.price,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: HomePalette.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    item.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: HomePalette.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 5,
                    runSpacing: 5,
                    children: item.tags.map(_buildTag).toList(),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      const Icon(Icons.star_rounded, size: 10, color: Color(0xFFF59E0B)),
                      const SizedBox(width: 4),
                      Text(
                        item.rating,
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: HomePalette.textPrimary,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '(${item.reviewCount})',
                        style: const TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w500,
                          color: HomePalette.textMuted,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTag(String tag) {
    Color bg;
    Color fg;
    final lower = tag.toLowerCase();
    if (lower.contains('plot')) {
      bg = HomePalette.peach;
      fg = const Color(0xFFC2410C);
    } else if (lower.contains('rent')) {
      bg = HomePalette.lilac;
      fg = HomePalette.primaryDark;
    } else if (lower.contains('sale')) {
      bg = HomePalette.sky;
      fg = const Color(0xFF1D4ED8);
    } else if (lower.contains('4 bhk')) {
      bg = HomePalette.pink;
      fg = const Color(0xFF9D174D);
    } else if (lower.contains('2 bhk') || lower.contains('3 bhk')) {
      bg = HomePalette.mint;
      fg = const Color(0xFF166534);
    } else {
      bg = HomePalette.lilac;
      fg = HomePalette.primaryDark;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(7),
      ),
      child: Text(
        tag,
        style: TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.w600,
          color: fg,
        ),
      ),
    );
  }
}
