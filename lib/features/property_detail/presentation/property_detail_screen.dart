import 'package:buildorado/core/routes/app_routes.dart';
import 'package:buildorado/core/constants/app_spacing.dart';
import 'package:buildorado/features/home/presentation/home_palette.dart';
import 'package:buildorado/features/property_detail/presentation/models/property_detail_models.dart';
import 'package:buildorado/features/property_detail/presentation/widgets/property_agent_card.dart';
import 'package:buildorado/features/property_detail/presentation/widgets/property_amenities_grid.dart';
import 'package:buildorado/features/property_detail/presentation/widgets/property_bottom_cta.dart';
import 'package:buildorado/features/property_detail/presentation/widgets/property_detail_hero.dart';
import 'package:buildorado/features/property_detail/presentation/widgets/property_detail_section_title.dart';
import 'package:buildorado/features/property_detail/presentation/widgets/property_info_header.dart';
import 'package:buildorado/features/property_detail/presentation/widgets/property_metric_grid.dart';
import 'package:buildorado/features/property_detail/presentation/widgets/property_price_breakdown_card.dart';
import 'package:buildorado/features/property_detail/presentation/widgets/property_similar_row.dart';
import 'package:buildorado/features/property_detail/presentation/widgets/property_tag_row.dart';
import 'package:flutter/material.dart';

class PropertyDetailScreen extends StatelessWidget {
  const PropertyDetailScreen({super.key});

  static const routeName = AppRoutes.propertyDetail;

  static const List<PropertyMetricItem> _metrics = [
    PropertyMetricItem(
      icon: Icons.square_foot_rounded,
      value: '2450',
      label: 'Sq. Ft.',
    ),
    PropertyMetricItem(
      icon: Icons.bed_rounded,
      value: '4 / 2',
      label: 'Bed / Bath',
    ),
    PropertyMetricItem(
      icon: Icons.apartment_rounded,
      value: '12th',
      label: 'Floor',
    ),
    PropertyMetricItem(
      icon: Icons.directions_car_rounded,
      value: '2 Cars',
      label: 'Parking',
    ),
  ];

  static const List<PropertyAmenityItem> _amenities = [
    PropertyAmenityItem(
      icon: Icons.pool_rounded,
      label: 'Pool',
      backgroundColor: HomePalette.lilac,
    ),
    PropertyAmenityItem(
      icon: Icons.fitness_center_rounded,
      label: 'Gym',
      backgroundColor: HomePalette.sky,
    ),
    PropertyAmenityItem(
      icon: Icons.elevator_rounded,
      label: 'Lift',
      backgroundColor: HomePalette.mint,
    ),
    PropertyAmenityItem(
      icon: Icons.directions_car_rounded,
      label: 'Parking',
      backgroundColor: HomePalette.peach,
    ),
    PropertyAmenityItem(
      icon: Icons.settings_input_antenna_rounded,
      label: 'Intercom',
      backgroundColor: HomePalette.pink,
    ),
    PropertyAmenityItem(
      icon: Icons.park_rounded,
      label: 'Garden',
      backgroundColor: Color(0xFFF0FDF4),
    ),
    PropertyAmenityItem(
      icon: Icons.lock_rounded,
      label: 'Security',
      backgroundColor: Color(0xFFFFF7ED),
    ),
    PropertyAmenityItem(
      icon: Icons.wb_sunny_rounded,
      label: 'Solar',
      backgroundColor: Color(0xFFF0F9FF),
    ),
  ];

  static const List<PriceBreakdownItem> _priceItems = [
    PriceBreakdownItem(label: 'Base price', value: 'INR 2,20,00,000'),
    PriceBreakdownItem(label: 'Floor rise charges', value: 'INR 4,00,000'),
    PriceBreakdownItem(label: 'Parking (2 slots)', value: 'INR 8,00,000'),
    PriceBreakdownItem(label: 'GST (5%)', value: 'INR 11,60,000'),
    PriceBreakdownItem(
      label: 'Total cost',
      value: 'INR 2,43,60,000',
      isTotal: true,
    ),
  ];

  static const List<SimilarPropertyItem> _similarProperties = [
    SimilarPropertyItem(
      icon: Icons.home_rounded,
      price: 'INR 85 L',
      name: 'Green Palms, Hinjewadi',
      colors: [Color(0xFFBAE6FD), Color(0xFF7DD3FC)],
    ),
    SimilarPropertyItem(
      icon: Icons.location_city_rounded,
      price: 'INR 1.1 Cr',
      name: 'Lotus Heights, Baner',
      colors: [Color(0xFFBBF7D0), Color(0xFF86EFAC)],
    ),
    SimilarPropertyItem(
      icon: Icons.apartment_rounded,
      price: 'INR 1.8 Cr',
      name: 'Pearl Towers, Kharadi',
      colors: [Color(0xFFFED7AA), Color(0xFFFDBA74)],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HomePalette.background,
      body: Column(
        children: [
          const Expanded(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: PropertyDetailHero()),
                SliverToBoxAdapter(child: _PropertyContent()),
              ],
            ),
          ),
          const PropertyBottomCta(),
        ],
      ),
    );
  }
}

class _PropertyContent extends StatelessWidget {
  const _PropertyContent();

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: const Offset(0, -24),
      child: Container(
        decoration: const BoxDecoration(
          color: HomePalette.background,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PropertyInfoHeader(),
            SizedBox(height: AppSpacing.md),
            PropertyTagRow(),
            SizedBox(height: AppSpacing.lg),
            PropertyMetricGrid(items: PropertyDetailScreen._metrics),
            SizedBox(height: AppSpacing.lg),
            _SoftDivider(),
            SizedBox(height: AppSpacing.lg),
            PropertyDetailSectionTitle(title: 'About this property'),
            SizedBox(height: AppSpacing.sm),
            Text(
              'Sky Residences offers luxurious 4 BHK apartments in the heart of Baner with stunning city views, premium finishes, and world-class amenities. Built by Buildoro Certified developers with 5-year warranty.',
              style: TextStyle(
                fontSize: 13,
                height: 1.7,
                fontWeight: FontWeight.w500,
                color: Color(0xFF6B5B9E),
              ),
            ),
            SizedBox(height: 6),
            Text(
              'Read more v',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: HomePalette.primary,
              ),
            ),
            SizedBox(height: AppSpacing.lg),
            _SoftDivider(),
            SizedBox(height: AppSpacing.lg),
            PropertyDetailSectionTitle(title: 'Amenities'),
            SizedBox(height: AppSpacing.sm),
            PropertyAmenitiesGrid(items: PropertyDetailScreen._amenities),
            SizedBox(height: AppSpacing.lg),
            _SoftDivider(),
            SizedBox(height: AppSpacing.lg),
            PropertyDetailSectionTitle(title: 'Price breakdown'),
            SizedBox(height: AppSpacing.sm),
            PropertyPriceBreakdownCard(items: PropertyDetailScreen._priceItems),
            SizedBox(height: AppSpacing.lg),
            PropertyDetailSectionTitle(title: 'Listed by'),
            SizedBox(height: AppSpacing.sm),
            PropertyAgentCard(),
            SizedBox(height: AppSpacing.lg),
            PropertyDetailSectionTitle(title: 'Similar properties'),
            SizedBox(height: AppSpacing.sm),
            PropertySimilarRow(items: PropertyDetailScreen._similarProperties),
          ],
        ),
      ),
    );
  }
}

class _SoftDivider extends StatelessWidget {
  const _SoftDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.transparent, Color(0xFFE0D7FF), Colors.transparent],
        ),
      ),
    );
  }
}
