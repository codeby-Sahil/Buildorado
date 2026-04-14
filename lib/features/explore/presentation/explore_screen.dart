import 'package:buildorado/core/routes/app_routes.dart';
import 'package:buildorado/features/explore/presentation/models/explore_models.dart';
import 'package:buildorado/features/explore/presentation/widgets/explore_chip_row.dart';
import 'package:buildorado/features/explore/presentation/widgets/explore_featured_banner.dart';
import 'package:buildorado/features/explore/presentation/widgets/explore_insight_pills.dart';
import 'package:buildorado/features/explore/presentation/widgets/explore_listing_card.dart';
import 'package:buildorado/features/explore/presentation/widgets/explore_listing_list_tile.dart';
import 'package:buildorado/features/explore/presentation/widgets/explore_map_card.dart';
import 'package:buildorado/features/home/presentation/home_palette.dart';
import 'package:buildorado/features/home/presentation/home_screen.dart';
import 'package:buildorado/features/home/presentation/widgets/home_bottom_nav.dart';
import 'package:buildorado/features/profile/presentation/profile_screen.dart';
import 'package:buildorado/features/property_detail/presentation/property_detail_screen.dart';
import 'package:buildorado/features/stats/presentation/stats_screen.dart';
import 'package:flutter/material.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  static const routeName = AppRoutes.explore;

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  int _selectedChip = 0;
  bool _showGrid = true;

  static const List<String> _chips = [
    'All',
    'Buy',
    'Rent',
    'Plot',
    'Commercial',
    'New Launch',
    'Ready',
  ];

  static const List<ExploreMapPinItem> _pins = [
    ExploreMapPinItem(
      price: 'INR 2.4Cr',
      leftFactor: .22,
      topFactor: .42,
      colors: [HomePalette.primary, Color(0xFFA855F7)],
    ),
    ExploreMapPinItem(
      price: 'INR 85L',
      leftFactor: .46,
      topFactor: .28,
      colors: [HomePalette.primary, HomePalette.primary],
      outlined: true,
    ),
    ExploreMapPinItem(
      price: 'INR 1.1Cr',
      leftFactor: .63,
      topFactor: .52,
      colors: [HomePalette.cyan, Color(0xFF0EA5E9)],
    ),
    ExploreMapPinItem(
      price: 'INR 55L',
      leftFactor: .78,
      topFactor: .32,
      colors: [Color(0xFFF59E0B), HomePalette.orange],
    ),
    ExploreMapPinItem(
      price: 'INR 1.8Cr',
      leftFactor: .35,
      topFactor: .62,
      colors: [Color(0xFF059669), HomePalette.green],
    ),
  ];

  static const List<ExploreInsightItem> _insights = [
    ExploreInsightItem(
      icon: Icons.show_chart_rounded,
      value: '+12%',
      label: 'YoY Growth',
      colors: [HomePalette.lilac, Color(0xFFDDD6FE)],
    ),
    ExploreInsightItem(
      icon: Icons.home_rounded,
      value: '248',
      label: 'New Listings',
      colors: [HomePalette.sky, Color(0xFFBFDBFE)],
    ),
    ExploreInsightItem(
      icon: Icons.verified_rounded,
      value: '98%',
      label: 'Verified',
      colors: [HomePalette.mint, Color(0xFFBBF7D0)],
    ),
    ExploreInsightItem(
      icon: Icons.bolt_rounded,
      value: '4.9*',
      label: 'Avg Rating',
      colors: [HomePalette.peach, Color(0xFFFED7AA)],
    ),
  ];

  static const List<ExploreListingItem> _listings = [
    ExploreListingItem(
      price: 'INR 85 L',
      name: 'Green Palms, Hinjewadi',
      tags: ['3 BHK', 'Rent'],
      rating: '4.7',
      reviewCount: '32',
      icon: Icons.home_rounded,
      colors: [Color(0xFFBAE6FD), Color(0xFF7DD3FC)],
    ),
    ExploreListingItem(
      price: 'INR 1.1 Cr',
      name: 'Lotus Heights, Baner',
      tags: ['2 BHK', 'Sale'],
      rating: '4.9',
      reviewCount: '58',
      icon: Icons.location_city_rounded,
      colors: [Color(0xFFBBF7D0), Color(0xFF86EFAC)],
      badgeLabel: 'NEW',
      badgeColors: [HomePalette.primary, Color(0xFFA855F7)],
    ),
    ExploreListingItem(
      price: 'INR 55 L',
      name: 'Sunridge Villas, Wakad',
      tags: ['Plot', 'Sale'],
      rating: '4.5',
      reviewCount: '19',
      icon: Icons.villa_rounded,
      colors: [Color(0xFFFED7AA), Color(0xFFFDBA74)],
      badgeLabel: 'HOT',
      badgeColors: [HomePalette.red, HomePalette.orange],
    ),
    ExploreListingItem(
      price: 'INR 1.8 Cr',
      name: 'Pearl Towers, Kharadi',
      tags: ['3 BHK', 'Sale'],
      rating: '4.8',
      reviewCount: '44',
      icon: Icons.apartment_rounded,
      colors: [Color(0xFFDDD6FE), Color(0xFFC4B5FD)],
      badgeLabel: 'TOP',
      badgeColors: [Color(0xFF059669), HomePalette.green],
    ),
    ExploreListingItem(
      price: 'INR 2.1 Cr',
      name: 'Azure Heights, Kalyani Nagar',
      tags: ['4 BHK', 'Sale'],
      rating: '4.6',
      reviewCount: '27',
      icon: Icons.castle_rounded,
      colors: [Color(0xFFFCE7F3), Color(0xFFF9A8D4)],
      badgeLabel: 'VR Tour',
      badgeColors: [HomePalette.cyan, Color(0xFF0EA5E9)],
    ),
    ExploreListingItem(
      price: 'INR 72 L',
      name: 'The Pines, Aundh',
      tags: ['2 BHK', 'Rent'],
      rating: '4.4',
      reviewCount: '11',
      icon: Icons.domain_rounded,
      colors: [Color(0xFFE0E7FF), Color(0xFFC7D2FE)],
      badgeLabel: 'NEW',
      badgeColors: [HomePalette.primary, Color(0xFFA855F7)],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HomePalette.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              _RoundIconButton(
                                icon: Icons.arrow_back_rounded,
                                onTap: () => Navigator.of(context).maybePop(),
                                circular: true,
                              ),
                              const SizedBox(width: 10),
                              const Expanded(child: _SearchField()),
                              const SizedBox(width: 10),
                              const _FilterFab(),
                            ],
                          ),
                          const SizedBox(height: 12),
                          ExploreChipRow(
                            items: _chips,
                            selectedIndex: _selectedChip,
                            onSelected: (index) => setState(() => _selectedChip = index),
                          ),
                          const SizedBox(height: 12),
                          const ExploreMapCard(pins: _pins),
                          const SizedBox(height: 16),
                          const ExploreInsightPills(items: _insights),
                          const SizedBox(height: 16),
                          ExploreFeaturedBanner(
                            onTap: () => Navigator.of(context).pushNamed(
                              PropertyDetailScreen.routeName,
                            ),
                          ),
                          const SizedBox(height: 18),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '248 Properties',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: HomePalette.textPrimary,
                                    ),
                                  ),
                                  SizedBox(height: 1),
                                  Text(
                                    'in Pune & surroundings',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w500,
                                      color: HomePalette.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: const [
                                        BoxShadow(
                                          color: Color(0x147850FF),
                                          blurRadius: 8,
                                          offset: Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    child: const Row(
                                      children: [
                                        Text(
                                          '<> Sort',
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                            color: HomePalette.primary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Container(
                                    padding: const EdgeInsets.all(3),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: const [
                                        BoxShadow(
                                          color: Color(0x147850FF),
                                          blurRadius: 8,
                                          offset: Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      children: [
                                        _ViewToggleButton(
                                          active: _showGrid,
                                          icon: Icons.grid_view_rounded,
                                          onTap: () => setState(() => _showGrid = true),
                                        ),
                                        _ViewToggleButton(
                                          active: !_showGrid,
                                          icon: Icons.view_list_rounded,
                                          onTap: () => setState(() => _showGrid = false),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          if (_showGrid)
                            GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: _listings.length,
                              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                                mainAxisExtent: 220,
                              ),
                              itemBuilder: (context, index) => ExploreListingCard(
                                item: _listings[index],
                                onTap: () => Navigator.of(context).pushNamed(
                                  PropertyDetailScreen.routeName,
                                ),
                              ),
                            )
                          else
                            Column(
                              children: _listings
                                  .map(
                                    (item) => Padding(
                                      padding: const EdgeInsets.only(bottom: 10),
                                      child: ExploreListingListTile(
                                        item: item,
                                        onTap: () => Navigator.of(context).pushNamed(
                                          PropertyDetailScreen.routeName,
                                        ),
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                          const SizedBox(height: 2),
                          Container(
                            height: 48,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: const Color(0xFFDDD6FE),
                                width: 2,
                                strokeAlign: BorderSide.strokeAlignInside,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: const Text(
                              '+ Load More Properties',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: HomePalette.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            HomeBottomNav(
              selectedIndex: 1,
              onTap: (index) {
                if (index == 0) {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute<void>(builder: (_) => const HomeView()),
                  );
                } else if (index == 2) {
                  Navigator.of(context).pushReplacementNamed(StatsScreen.routeName);
                } else if (index == 3) {
                  Navigator.of(context).pushReplacementNamed(ProfileScreen.routeName);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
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
          Icon(Icons.search_rounded, size: 15, color: HomePalette.primary),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              'Search city, locality, project...',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: HomePalette.textMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterFab extends StatelessWidget {
  const _FilterFab();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 46,
      height: 46,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: const LinearGradient(
          colors: [HomePalette.primary, HomePalette.blue],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x597C3AED),
            blurRadius: 14,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          const Center(
            child: Icon(Icons.tune_rounded, size: 18, color: Colors.white),
          ),
          Positioned(
            top: 9,
            right: 9,
            child: Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: HomePalette.orange,
                border: Border.all(color: Colors.white, width: 2),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RoundIconButton extends StatelessWidget {
  const _RoundIconButton({
    required this.icon,
    this.onTap,
    this.circular = false,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final bool circular;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: circular ? BoxShape.circle : BoxShape.rectangle,
          borderRadius: circular ? null : BorderRadius.circular(14),
          boxShadow: const [
            BoxShadow(
              color: Color(0x217850FF),
              blurRadius: 12,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Icon(icon, size: 18, color: HomePalette.textPrimary),
      ),
    );
  }
}

class _ViewToggleButton extends StatelessWidget {
  const _ViewToggleButton({
    required this.active,
    required this.icon,
    this.onTap,
  });

  final bool active;
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 30,
        height: 26,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(9),
          gradient: active
              ? const LinearGradient(colors: [HomePalette.primary, HomePalette.blue])
              : null,
        ),
        child: Icon(
          icon,
          size: 13,
          color: active ? Colors.white : HomePalette.textSecondary,
        ),
      ),
    );
  }
}
