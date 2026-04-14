import 'package:buildorado/features/home/presentation/home_palette.dart';
import 'package:buildorado/features/stats/presentation/models/stats_models.dart';
import 'package:flutter/material.dart';

class ClientSentimentCard extends StatelessWidget {
  const ClientSentimentCard({
    super.key,
    required this.reviews,
  });

  final List<ReviewItem> reviews;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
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
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Column(
                children: [
                  Text(
                    '4.8',
                    style: TextStyle(
                      fontSize: 36,
                      height: 1,
                      fontWeight: FontWeight.w800,
                      color: HomePalette.textPrimary,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    '★★★★★',
                    style: TextStyle(
                      fontSize: 14,
                      letterSpacing: 2,
                      color: Color(0xFFF59E0B),
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    '142 reviews',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: HomePalette.textSecondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16),
              const Expanded(child: _RatingsBars()),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.only(top: 12),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: HomePalette.divider)),
            ),
            child: Column(
              children: reviews.map((review) => _ReviewRow(item: review)).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _RatingsBars extends StatelessWidget {
  const _RatingsBars();

  @override
  Widget build(BuildContext context) {
    const data = [
      ('5', .78, '110', null),
      ('4', .15, '21', null),
      ('3', .06, '8', null),
      ('2', .02, '2', Color(0xFFF97316)),
      ('1', .01, '1', Color(0xFFEF4444)),
    ];

    return Column(
      children: data.map((row) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 5),
          child: Row(
            children: [
              SizedBox(
                width: 12,
                child: Text(
                  row.$1,
                  textAlign: TextAlign.right,
                  style: const TextStyle(fontSize: 10, color: HomePalette.textSecondary),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Container(
                  height: 6,
                  decoration: BoxDecoration(
                    color: HomePalette.lilac,
                    borderRadius: BorderRadius.circular(3),
                  ),
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: row.$2,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(3),
                        gradient: row.$4 == null
                            ? const LinearGradient(colors: [HomePalette.primary, HomePalette.cyan])
                            : null,
                        color: row.$4,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 18,
                child: Text(
                  row.$3,
                  style: const TextStyle(fontSize: 10, color: HomePalette.textMuted),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class _ReviewRow extends StatelessWidget {
  const _ReviewRow({required this.item});

  final ReviewItem item;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: LinearGradient(colors: item.avatarColors),
            ),
            alignment: Alignment.center,
            child: Text(
              item.initials,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      item.name,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: HomePalette.textPrimary,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      item.ratingText,
                      style: const TextStyle(
                        fontSize: 9,
                        color: Color(0xFFF59E0B),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 1),
                Text(
                  item.review,
                  style: const TextStyle(
                    fontSize: 10,
                    height: 1.4,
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
  }
}
