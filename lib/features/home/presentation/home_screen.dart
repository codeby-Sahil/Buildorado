import 'package:buildorado/core/constants/app_spacing.dart';
import 'package:buildorado/features/explore/presentation/explore_screen.dart';
import 'package:buildorado/features/home/presentation/home_palette.dart';
import 'package:buildorado/features/home/presentation/widgets/home_bottom_nav.dart';
import 'package:buildorado/features/profile/presentation/profile_screen.dart';
import 'package:buildorado/features/property_detail/presentation/property_detail_screen.dart';
import 'package:buildorado/features/stats/presentation/stats_screen.dart';
import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  static const List<_QuickFilterData> _quickFilters = [
    _QuickFilterData(
      label: 'Flats',
      icon: Icons.home_rounded,
      backgroundColor: HomePalette.lilac,
      iconColor: HomePalette.primary,
    ),
    _QuickFilterData(
      label: 'Villas',
      icon: Icons.account_balance_rounded,
      backgroundColor: HomePalette.sky,
      iconColor: HomePalette.blue,
    ),
    _QuickFilterData(
      label: 'Plots',
      icon: Icons.public_rounded,
      backgroundColor: HomePalette.mint,
      iconColor: Color(0xFF166534),
    ),
    _QuickFilterData(
      label: 'Commercial',
      icon: Icons.apartment_rounded,
      backgroundColor: HomePalette.peach,
      iconColor: Color(0xFFC2410C),
    ),
    _QuickFilterData(
      label: 'New Launch',
      icon: Icons.auto_awesome_rounded,
      backgroundColor: HomePalette.pink,
      iconColor: Color(0xFFBE185D),
    ),
  ];

  static const List<_FeaturedListingData> _featuredListings = [
    _FeaturedListingData(
      price: 'INR 2.4 Cr',
      name: 'Sky Residences, Baner',
      primaryTag: '4 BHK',
      secondaryTag: 'Sale',
      icon: Icons.apartment_rounded,
      colors: [Color(0xFFE9E3FF), Color(0xFFC4B5FD)],
      badgeLabel: 'HOT',
      badgeColors: [HomePalette.red, HomePalette.orange],
      tagColor: HomePalette.primary,
    ),
    _FeaturedListingData(
      price: 'INR 85 L',
      name: 'Green Palms, Hinjewadi',
      primaryTag: '3 BHK',
      secondaryTag: 'Rent',
      icon: Icons.holiday_village_rounded,
      colors: [Color(0xFFBAE6FD), Color(0xFF7DD3FC)],
      badgeLabel: 'NEW',
      badgeColors: [HomePalette.primary, Color(0xFFA855F7)],
      tagColor: HomePalette.blue,
    ),
    _FeaturedListingData(
      price: 'INR 1.1 Cr',
      name: 'Lotus Heights, Baner',
      primaryTag: '2 BHK',
      secondaryTag: 'Sale',
      icon: Icons.account_balance_rounded,
      colors: [Color(0xFFBBF7D0), Color(0xFF86EFAC)],
      badgeLabel: 'TOP',
      badgeColors: [Color(0xFF059669), HomePalette.green],
      tagColor: Color(0xFF166534),
    ),
    _FeaturedListingData(
      price: 'INR 55 L',
      name: 'Sunridge Villas, Wakad',
      primaryTag: 'Plot',
      secondaryTag: 'Sale',
      icon: Icons.cottage_rounded,
      colors: [Color(0xFFFED7AA), Color(0xFFFDBA74)],
      tagColor: Color(0xFFC2410C),
    ),
  ];

  static const List<_StayData> _nearbyStays = [
    _StayData(
      type: 'Hotel in Pimpri-Chinchwad',
      name: 'Zen Suite Room in Pimple Saudagar/Nilakh',
      meta: '1 bedroom  |  1 bed  |  1 bathroom',
      price: 'INR 3,424',
      nights: 'for 2 nights',
      rating: '4.93',
      reviews: '15',
      icon: Icons.bed_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1618220179428-22790b461013?auto=format&fit=crop&w=1200&q=80',
      imageColors: [Color(0xFFC4B5FD), Color(0xFFA78BFA), HomePalette.primary],
      badgeLabel: 'Guest favourite',
      dotCount: 5,
    ),
    _StayData(
      type: 'Apartment in Wakad',
      name: 'Serenity Studio near Hinjewadi IT Park',
      meta: 'Studio  |  1 bed  |  1 bathroom',
      price: 'INR 2,800',
      nights: 'for 2 nights',
      rating: '4.87',
      reviews: '28',
      icon: Icons.weekend_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?auto=format&fit=crop&w=1200&q=80',
      imageColors: [Color(0xFF7DD3FC), Color(0xFF38BDF8), Color(0xFF0284C7)],
      dotCount: 3,
    ),
    _StayData(
      type: 'Villa in Baner',
      name: 'Green Garden Villa with Private Terrace',
      meta: '2 bedrooms  |  2 beds  |  2 bathrooms',
      price: 'INR 5,100',
      nights: 'for 2 nights',
      rating: '4.96',
      reviews: '42',
      icon: Icons.local_florist_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?auto=format&fit=crop&w=1200&q=80',
      imageColors: [Color(0xFF86EFAC), Color(0xFF4ADE80), Color(0xFF16A34A)],
      badgeLabel: 'Top Rated',
      dotCount: 4,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _HomeColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const _TopBar(),
                          const _HeroCard(),
                          const _SearchArea(),
                          _QuickFilters(items: _quickFilters),
                          const _SectionHeader(
                            title: 'Featured Listings',
                            action: 'See all ->',
                          ),
                          _FeaturedListings(items: _featuredListings),
                          const _SectionHeader(
                            title: 'Nearby Stays',
                            action: 'See all ->',
                          ),
                          const _PriceNotice(),
                          _StayList(items: _nearbyStays),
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

class _HomeColors {
  _HomeColors._();

  static const Color background = Color(0xFFFAF8F4);
  static const Color ink = Color(0xFF2D1A4E);
  static const Color muted = Color(0xFFA899C8);
  static const Color softText = Color(0xFF7C6AAA);
  static const Color surface = Colors.white;
}

//////////////////////////////////////////////////////////////////////TOP BAR

class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.location_on_rounded,
                    size: 14,
                    color: HomePalette.primary,
                  ),
                  SizedBox(width: 3),
                  Text(
                    'Current location',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: _HomeColors.muted,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 3),
              Row(
                children: [
                  Text(
                    'Pune, Maharashtra',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: _HomeColors.ink,
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 18,
                    color: HomePalette.primary,
                  ),
                ],
              ),
            ],
          ),
          Row(
            children: [
              _IconTile(
                icon: Icons.notifications_rounded,
                onTap: () {},
                hasDot: true,
              ),
              const SizedBox(width: 10),
              GestureDetector(
                onTap: () =>
                    Navigator.of(context).pushNamed(ProfileScreen.routeName),
                child: Container(
                  width: 42,
                  height: 42,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [HomePalette.primary, HomePalette.cyan],
                    ),
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x407C3AED),
                        blurRadius: 14,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Text(
                    'AK',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
//////////////////////////////////////////////////////////////////////ICON TITLE

class _IconTile extends StatelessWidget {
  const _IconTile({required this.icon, this.onTap, this.hasDot = false});

  final IconData icon;
  final VoidCallback? onTap;
  final bool hasDot;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: _HomeColors.surface,
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [
            BoxShadow(
              color: Color(0x147850FF),
              blurRadius: 10,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(icon, size: 21, color: _HomeColors.ink),
            if (hasDot)
              Positioned(
                top: 9,
                right: 10,
                child: Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [HomePalette.orange, HomePalette.red],
                    ),
                    borderRadius: BorderRadius.circular(7),
                    border: Border.all(
                      color: _HomeColors.background,
                      width: 1.5,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
//////////////////////////////////////////////////////////////////////HERO CARD

class _HeroCard extends StatelessWidget {
  const _HeroCard();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () =>
          Navigator.of(context).pushNamed(PropertyDetailScreen.routeName),
      child: Container(
        margin: const EdgeInsets.fromLTRB(20, 8, 20, 20),
        padding: const EdgeInsets.fromLTRB(20, 22, 20, 20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [HomePalette.primary, HomePalette.blue, HomePalette.cyan],
            stops: [0, 0.55, 1],
          ),
          borderRadius: BorderRadius.circular(26),
          boxShadow: const [
            BoxShadow(
              color: Color(0x387C3AED),
              blurRadius: 32,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Stack(
          children: [
            const Positioned(
              top: -58,
              right: -45,
              child: _HeroCircle(size: 160, opacity: 0.08),
            ),
            const Positioned(
              bottom: -67,
              right: 24,
              child: _HeroCircle(size: 110, opacity: 0.06),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.star_rounded, size: 13, color: Colors.white),
                      SizedBox(width: 5),
                      Text(
                        'Top Pick Today',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Find Your Dream\nProperty in Pune',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '248 new listings this week | Best deals curated for you',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.72),
                    fontSize: 12,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Expanded(
                      child: Row(
                        children: [
                          _HeroStat(value: '2.4K+', label: 'Listings'),
                          SizedBox(width: 20),
                          _HeroStat(value: '98%', label: 'Verified'),
                          SizedBox(width: 20),
                          _HeroStat(value: '4.9', label: 'Rated'),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.20),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.40),
                          width: 1.5,
                        ),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Explore',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          SizedBox(width: 5),
                          Icon(
                            Icons.arrow_forward_rounded,
                            color: Colors.white,
                            size: 15,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
//////////////////////////////////////////////////////////////////////HERO TITLE

class _HeroCircle extends StatelessWidget {
  const _HeroCircle({required this.size, required this.opacity});

  final double size;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: opacity),
        shape: BoxShape.circle,
      ),
    );
  }
}
//////////////////////////////////////////////////////////////////////TOP BAR

class _HeroStat extends StatelessWidget {
  const _HeroStat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 1),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.60),
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}
//////////////////////////////////////////////////////////////////////TOP BAR

class _SearchArea extends StatelessWidget {
  const _SearchArea();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
      child: Container(
        height: 50,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(
          color: _HomeColors.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Color(0x147850FF),
              blurRadius: 14,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: const Row(
          children: [
            Icon(Icons.search_rounded, color: HomePalette.primary, size: 20),
            SizedBox(width: 12),
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search city, area, project name...',
                  hintStyle: TextStyle(color: Color(0xFFC4B8E0), fontSize: 14),
                  border: InputBorder.none,
                  isCollapsed: true,
                ),
                style: TextStyle(color: _HomeColors.ink, fontSize: 14),
              ),
            ),
            SizedBox(width: 12),
            SizedBox(
              width: 1,
              height: 22,
              child: DecoratedBox(
                decoration: BoxDecoration(color: Color(0xFFEDE8F8)),
              ),
            ),
            SizedBox(width: 12),
            Icon(Icons.tune_rounded, color: HomePalette.primary, size: 20),
          ],
        ),
      ),
    );
  }
}
//////////////////////////////////////////////////////////////////////TOP BAR

class _QuickFilters extends StatelessWidget {
  const _QuickFilters({required this.items});

  final List<_QuickFilterData> items;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 22),
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final item = items[index];
          return SizedBox(
            width: 58,
            child: Column(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: item.backgroundColor,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Icon(item.icon, color: item.iconColor, size: 24),
                ),
                const SizedBox(height: 6),
                Text(
                  item.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: _HomeColors.softText,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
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
//////////////////////////////////////////////////////////////////////TOP BAR

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.action});

  final String title;
  final String action;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: _HomeColors.ink,
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            action,
            style: const TextStyle(
              color: HomePalette.primary,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
//////////////////////////////////////////////////////////////////////TOP BAR

class _FeaturedListings extends StatelessWidget {
  const _FeaturedListings({required this.items});

  final List<_FeaturedListingData> items;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 14),
        itemBuilder: (context, index) {
          final item = items[index];
          return _FeaturedCard(
            item: item,
            onTap: () =>
                Navigator.of(context).pushNamed(PropertyDetailScreen.routeName),
          );
        },
      ),
    );
  }
}
//////////////////////////////////////////////////////////////////////TOP BAR

class _FeaturedCard extends StatelessWidget {
  const _FeaturedCard({required this.item, this.onTap});

  final _FeaturedListingData item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 175,
        decoration: BoxDecoration(
          color: _HomeColors.surface,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Color(0x147850FF),
              blurRadius: 14,
              offset: Offset(0, 3),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 110,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: item.colors,
                ),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Icon(
                    item.icon,
                    color: _HomeColors.ink.withValues(alpha: 0.42),
                    size: 42,
                  ),
                  if (item.badgeLabel != null && item.badgeColors != null)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: item.badgeColors!),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          item.badgeLabel!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ),
                    ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.88),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.favorite_border_rounded,
                        color: _HomeColors.ink,
                        size: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(13, 11, 13, 13),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.price,
                    style: const TextStyle(
                      color: _HomeColors.ink,
                      fontSize: 15,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: _HomeColors.muted,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _ListingTag(label: item.primaryTag, color: item.tagColor),
                      const SizedBox(width: 6),
                      const _ListingTag(label: 'Sale', color: HomePalette.blue),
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
}
//////////////////////////////////////////////////////////////////////TOP BAR

class _ListingTag extends StatelessWidget {
  const _ListingTag({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 9,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
//////////////////////////////////////////////////////////////////////TOP BAR

class _PriceNotice extends StatelessWidget {
  const _PriceNotice();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 6),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [HomePalette.primary, Color(0xFFA855F7)],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x337C3AED),
                  blurRadius: 10,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.sell_rounded, color: Colors.white, size: 13),
                SizedBox(width: 6),
                Text(
                  'Prices include all fees',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const Expanded(
            child: Text(
              '| 22 May - 24 | 1 guest',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: _HomeColors.muted,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
//////////////////////////////////////////////////////////////////////TOP BAR

class _StayList extends StatelessWidget {
  const _StayList({required this.items});

  final List<_StayData> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (int index = 0; index < items.length; index++) ...[
          _StayCard(item: items[index]),
          if (index != items.length - 1) const _StayDivider(),
        ],
      ],
    );
  }
}

class _StayCard extends StatefulWidget {
  const _StayCard({required this.item});

  final _StayData item;

  @override
  State<_StayCard> createState() => _StayCardState();
}

class _StayCardState extends State<_StayCard> {
  bool _liked = false;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;

    return GestureDetector(
      onTap: () =>
          Navigator.of(context).pushNamed(PropertyDetailScreen.routeName),
      child: Container(
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 14),
        decoration: BoxDecoration(
          color: _HomeColors.surface,
          borderRadius: BorderRadius.circular(22),
          boxShadow: const [
            BoxShadow(
              color: Color(0x147850FF),
              blurRadius: 16,
              offset: Offset(0, 3),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 195,
              width: double.infinity,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned.fill(
                    child: Image.network(
                      item.imageUrl,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;

                        return _StayImageFallback(item: item);
                      },
                      errorBuilder: (_, __, ___) =>
                          _StayImageFallback(item: item),
                    ),
                  ),
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withValues(alpha: 0.02),
                            Colors.black.withValues(alpha: 0.18),
                          ],
                        ),
                      ),
                    ),
                  ),
                  if (item.badgeLabel != null)
                    Positioned(
                      top: 12,
                      left: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x1A000000),
                              blurRadius: 8,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              size: 13,
                              color: Color(0xFFF59E0B),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              item.badgeLabel!,
                              style: const TextStyle(
                                color: _HomeColors.ink,
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: GestureDetector(
                      onTap: () => setState(() => _liked = !_liked),
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: _liked
                              ? HomePalette.red.withValues(alpha: 0.85)
                              : Colors.black.withValues(alpha: 0.22),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          _liked
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 10,
                    child: _ImageDots(count: item.dotCount),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 13, 15, 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          item.type,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: _HomeColors.ink,
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.star_rounded,
                            size: 14,
                            color: Color(0xFFF59E0B),
                          ),
                          const SizedBox(width: 3),
                          Text(
                            item.rating,
                            style: const TextStyle(
                              color: _HomeColors.ink,
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            ' (${item.reviews})',
                            style: const TextStyle(
                              color: _HomeColors.muted,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    item.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: _HomeColors.softText,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    item.meta,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: _HomeColors.muted,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        item.price,
                        style: const TextStyle(
                          color: _HomeColors.ink,
                          fontSize: 15,
                          fontWeight: FontWeight.w900,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        item.nights,
                        style: const TextStyle(
                          color: _HomeColors.muted,
                          fontSize: 11,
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
}
//////////////////////////////////////////////////////////////////////TOP BAR

class _StayImageFallback extends StatelessWidget {
  const _StayImageFallback({required this.item});

  final _StayData item;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: item.imageColors,
        ),
      ),
      child: Center(
        child: Icon(
          item.icon,
          size: 64,
          color: Colors.white.withValues(alpha: 0.78),
        ),
      ),
    );
  }
}
//////////////////////////////////////////////////////////////////////TOP BAR

class _ImageDots extends StatelessWidget {
  const _ImageDots({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        count,
        (index) => Container(
          width: index == 0 ? 16 : 6,
          height: 6,
          margin: const EdgeInsets.symmetric(horizontal: 2.5),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: index == 0 ? 1 : 0.45),
            borderRadius: BorderRadius.circular(6),
          ),
        ),
      ),
    );
  }
}
//////////////////////////////////////////////////////////////////////TOP BAR

class _StayDivider extends StatelessWidget {
  const _StayDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1,
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.transparent,
            const Color(0xFFE8E2F5).withValues(alpha: 0.9),
            Colors.transparent,
          ],
        ),
      ),
    );
  }
}
//////////////////////////////////////////////////////////////////////TOP BAR

class _QuickFilterData {
  const _QuickFilterData({
    required this.label,
    required this.icon,
    required this.backgroundColor,
    required this.iconColor,
  });

  final String label;
  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;
}

class _FeaturedListingData {
  const _FeaturedListingData({
    required this.price,
    required this.name,
    required this.primaryTag,
    required this.secondaryTag,
    required this.icon,
    required this.colors,
    required this.tagColor,
    this.badgeLabel,
    this.badgeColors,
  });

  final String price;
  final String name;
  final String primaryTag;
  final String secondaryTag;
  final IconData icon;
  final List<Color> colors;
  final Color tagColor;
  final String? badgeLabel;
  final List<Color>? badgeColors;
}

class _StayData {
  const _StayData({
    required this.type,
    required this.name,
    required this.meta,
    required this.price,
    required this.nights,
    required this.rating,
    required this.reviews,
    required this.icon,
    required this.imageUrl,
    required this.imageColors,
    required this.dotCount,
    this.badgeLabel,
  });

  final String type;
  final String name;
  final String meta;
  final String price;
  final String nights;
  final String rating;
  final String reviews;
  final IconData icon;
  final String imageUrl;
  final List<Color> imageColors;
  final int dotCount;
  final String? badgeLabel;
}
