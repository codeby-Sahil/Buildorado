import 'package:buildorado/core/constants/app_spacing.dart';
import 'package:buildorado/features/home/presentation/home_palette.dart';
import 'package:buildorado/features/home/presentation/models/home_dashboard_models.dart';
import 'package:buildorado/features/home/presentation/widgets/home_activity_list.dart';
import 'package:buildorado/features/home/presentation/widgets/home_bottom_nav.dart';
import 'package:buildorado/features/home/presentation/widgets/home_featured_card.dart';
import 'package:buildorado/features/home/presentation/widgets/home_header.dart';
import 'package:buildorado/features/home/presentation/widgets/home_hero_banner.dart';
import 'package:buildorado/features/home/presentation/widgets/home_portfolio_grid.dart';
import 'package:buildorado/features/home/presentation/widgets/home_quick_filter_row.dart';
import 'package:buildorado/features/home/presentation/widgets/home_search_bar.dart';
import 'package:buildorado/features/home/presentation/widgets/home_section_header.dart';
import 'package:buildorado/features/explore/presentation/explore_screen.dart';
import 'package:buildorado/features/profile/presentation/profile_screen.dart';
import 'package:buildorado/features/property_detail/presentation/property_detail_screen.dart';
import 'package:buildorado/features/stats/presentation/stats_screen.dart';
import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  static const List<QuickFilterItem> _quickFilters = [
    QuickFilterItem(
      label: 'Buy',
      icon: Icons.home_rounded,
      colors: [HomePalette.lilac, Color(0xFFDDD6FE)],
    ),
    QuickFilterItem(
      label: 'Rent',
      icon: Icons.key_rounded,
      colors: [HomePalette.sky, Color(0xFFBFDBFE)],
    ),
    QuickFilterItem(
      label: 'Plots',
      icon: Icons.park_rounded,
      colors: [HomePalette.mint, Color(0xFFBBF7D0)],
    ),
    QuickFilterItem(
      label: 'Commercial',
      icon: Icons.apartment_rounded,
      colors: [HomePalette.peach, Color(0xFFFED7AA)],
    ),
    QuickFilterItem(
      label: 'New Launch',
      icon: Icons.auto_awesome_rounded,
      colors: [HomePalette.pink, Color(0xFFFBCFE8)],
    ),
  ];

  static const List<FeaturedListingItem> _featuredListings = [
    FeaturedListingItem(
      price: 'INR 2.4 Cr',
      name: 'Sky Residences, Baner',
      primaryTag: '4 BHK',
      secondaryTag: 'Sale',
      icon: Icons.apartment_rounded,
      colors: [Color(0xFFDDD6FE), Color(0xFFC4B5FD)],
      badgeLabel: 'HOT',
      badgeColors: [HomePalette.red, HomePalette.orange],
    ),
    FeaturedListingItem(
      price: 'INR 85 L',
      name: 'Green Palms, Hinjewadi',
      primaryTag: '3 BHK',
      secondaryTag: 'Rent',
      icon: Icons.home_rounded,
      colors: [Color(0xFFBAE6FD), Color(0xFF7DD3FC)],
      badgeLabel: 'NEW',
      badgeColors: [HomePalette.primary, Color(0xFFA855F7)],
    ),
    FeaturedListingItem(
      price: 'INR 1.1 Cr',
      name: 'Lotus Heights, Baner',
      primaryTag: '2 BHK',
      secondaryTag: 'Sale',
      icon: Icons.location_city_rounded,
      colors: [Color(0xFFBBF7D0), Color(0xFF86EFAC)],
      badgeLabel: 'TOP',
      badgeColors: [Color(0xFF059669), HomePalette.green],
    ),
    FeaturedListingItem(
      price: 'INR 55 L',
      name: 'Sunridge Villas, Wakad',
      primaryTag: 'Plot',
      secondaryTag: 'Sale',
      icon: Icons.villa_rounded,
      colors: [Color(0xFFFED7AA), Color(0xFFFDBA74)],
    ),
  ];

  static const List<PortfolioStatItem> _portfolioStats = [
    PortfolioStatItem(
      value: '24',
      label: 'Active Listings',
      change: '+3 this week',
      icon: Icons.home_work_rounded,
      colors: [HomePalette.primary, Color(0xFFA855F7)],
    ),
    PortfolioStatItem(
      value: 'INR 1.2Cr',
      label: 'Pipeline Value',
      change: '+12% growth',
      icon: Icons.payments_rounded,
      colors: [HomePalette.cyan, Color(0xFF0EA5E9)],
    ),
    PortfolioStatItem(
      value: '7',
      label: 'Closed Deals',
      change: 'Best month',
      icon: Icons.verified_rounded,
      colors: [Color(0xFF059669), HomePalette.green],
    ),
    PortfolioStatItem(
      value: '38',
      label: 'New Leads',
      change: '+8 today',
      icon: Icons.groups_rounded,
      colors: [Color(0xFFF59E0B), HomePalette.orange],
    ),
  ];

  static const List<ActivityItem> _activities = [
    ActivityItem(
      title: 'Sky Residences viewed',
      subtitle: '3 inquiries today',
      trailing: '+3',
      time: '2h ago',
      icon: Icons.trending_up_rounded,
      backgroundColor: HomePalette.lilac,
    ),
    ActivityItem(
      title: 'Deal closed | Lotus Heights',
      subtitle: 'INR 1.1 Cr | Baner',
      trailing: 'Done',
      time: 'Yesterday',
      icon: Icons.verified_rounded,
      backgroundColor: HomePalette.sky,
      trailingColor: Color(0xFF059669),
    ),
    ActivityItem(
      title: 'New listing added',
      subtitle: 'Pearl Towers, Kharadi',
      trailing: 'Live',
      time: '2d ago',
      icon: Icons.location_on_rounded,
      backgroundColor: HomePalette.mint,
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
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.lg,
                      14,
                      AppSpacing.lg,
                      AppSpacing.xl,
                    ),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const HomeHeader(),
                          const SizedBox(height: AppSpacing.md),
                          const HomeHeroBanner(),
                          const SizedBox(height: AppSpacing.lg),
                          const HomeSearchBar(),
                          const SizedBox(height: 18),
                          const HomeQuickFilterRow(items: _quickFilters),
                          const SizedBox(height: AppSpacing.xl),
                          const HomeSectionHeader(
                            title: 'Featured Listings',
                            action: 'See all >',
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          SizedBox(
                            height: 214,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: _featuredListings.length,
                              itemBuilder: (context, index) {
                                return HomeFeaturedCard(
                                  item: _featuredListings[index],
                                  onTap: () => Navigator.of(context).pushNamed(
                                    PropertyDetailScreen.routeName,
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xl),
                          const HomeSectionHeader(
                            title: 'Your Portfolio',
                            action: 'Full stats >',
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          const HomePortfolioGrid(items: _portfolioStats),
                          const SizedBox(height: AppSpacing.xl),
                          const HomeSectionHeader(
                            title: 'Recent Activity',
                            action: 'View all >',
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          const HomeActivityList(items: _activities),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            HomeBottomNav(
              selectedIndex: 0,
              onTap: (index) {
                if (index == 1) {
                  Navigator.of(context).pushNamed(ExploreScreen.routeName);
                } else if (index == 2) {
                  Navigator.of(context).pushNamed(StatsScreen.routeName);
                } else if (index == 3) {
                  Navigator.of(context).pushNamed(ProfileScreen.routeName);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
