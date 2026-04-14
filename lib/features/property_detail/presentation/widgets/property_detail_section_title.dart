import 'package:buildorado/features/home/presentation/home_palette.dart';
import 'package:flutter/material.dart';

class PropertyDetailSectionTitle extends StatelessWidget {
  const PropertyDetailSectionTitle({
    super.key,
    required this.title,
  });

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        color: HomePalette.textPrimary,
      ),
    );
  }
}
