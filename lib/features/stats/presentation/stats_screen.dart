import 'package:buildorado/core/routes/app_routes.dart';
import 'package:buildorado/features/explore/presentation/explore_screen.dart';
import 'package:buildorado/features/home/presentation/home_palette.dart';
import 'package:buildorado/features/home/presentation/home_screen.dart';
import 'package:buildorado/features/home/presentation/widgets/home_bottom_nav.dart';
import 'package:buildorado/features/profile/presentation/profile_screen.dart';
import 'package:buildorado/features/stats/presentation/models/stats_models.dart';
import 'package:buildorado/features/stats/presentation/widgets/client_sentiment_card.dart';
import 'package:buildorado/features/stats/presentation/widgets/demand_zones_card.dart';
import 'package:buildorado/features/stats/presentation/widgets/lead_funnel_card.dart';
import 'package:buildorado/features/stats/presentation/widgets/price_movement_row.dart';
import 'package:buildorado/features/stats/presentation/widgets/redevelopment_row.dart';
import 'package:buildorado/features/stats/presentation/widgets/reminder_card.dart';
import 'package:buildorado/features/stats/presentation/widgets/stats_section_header.dart';
import 'package:buildorado/features/stats/presentation/widgets/stats_status_row.dart';
import 'package:buildorado/features/stats/presentation/widgets/top_performing_listing_card.dart';
import 'package:flutter/material.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  static const routeName = AppRoutes.stats;

  static const List<StatsStatusItem> _statuses = [
    StatsStatusItem(value: '24', label: 'Live', color: Color(0xFF059669)),
    StatsStatusItem(value: '7', label: 'Sold', color: HomePalette.primary),
    StatsStatusItem(value: '11', label: 'Rented', color: Color(0xFF0EA5E9)),
    StatsStatusItem(value: '5', label: 'Pending', color: HomePalette.orange, showDot: false),
  ];

  static const List<LeadFunnelItem> _funnelItems = [
    LeadFunnelItem(
      label: 'Inquiries',
      count: '148',
      percent: '100%',
      colors: [HomePalette.primary, Color(0xFFA855F7)],
    ),
    LeadFunnelItem(
      label: 'Site Visits',
      count: '106',
      percent: '72%',
      colors: [HomePalette.blue, Color(0xFF3B82F6)],
    ),
    LeadFunnelItem(
      label: 'Negotiating',
      count: '56',
      percent: '38%',
      colors: [HomePalette.cyan, Color(0xFF0EA5E9)],
    ),
    LeadFunnelItem(
      label: 'Closed',
      count: '26',
      percent: '18%',
      colors: [Color(0xFF059669), HomePalette.green],
    ),
  ];

  static const List<PriceMovementItem> _priceMovement = [
    PriceMovementItem(
      name: 'Green Palms',
      area: 'Hinjewadi | 3 BHK',
      oldPrice: 'INR 93L',
      newPrice: 'INR 85L',
      delta: '↓ 8%',
      isRise: false,
      icon: Icons.home_rounded,
      iconBackground: Color(0xFFDCFCE7),
    ),
    PriceMovementItem(
      name: 'Sunridge Villas',
      area: 'Wakad | Plot',
      oldPrice: 'INR 62L',
      newPrice: 'INR 55L',
      delta: '↓ 12%',
      isRise: false,
      icon: Icons.villa_rounded,
      iconBackground: Color(0xFFFEE2E2),
    ),
    PriceMovementItem(
      name: 'Pearl Towers',
      area: 'Kharadi | 3 BHK',
      oldPrice: 'INR 1.71Cr',
      newPrice: 'INR 1.8Cr',
      delta: '↑ 5%',
      isRise: true,
      icon: Icons.apartment_rounded,
      iconBackground: Color(0xFFDCFCE7),
    ),
    PriceMovementItem(
      name: 'Lotus Heights',
      area: 'Baner | 2 BHK',
      oldPrice: 'INR 1.17Cr',
      newPrice: 'INR 1.1Cr',
      delta: '↓ 6%',
      isRise: false,
      icon: Icons.location_city_rounded,
      iconBackground: Color(0xFFFEE2E2),
    ),
  ];

  static const List<ReviewItem> _reviews = [
    ReviewItem(
      initials: 'RK',
      name: 'Rahul Khanna',
      review: 'Arjun helped us close Sky Residences in record time. Very professional!',
      ratingText: '★★★★★',
      avatarColors: [HomePalette.primary, HomePalette.cyan],
    ),
    ReviewItem(
      initials: 'PS',
      name: 'Priya Shah',
      review: 'Great experience, fast responses. Found our dream home in Baner.',
      ratingText: '★★★★☆',
      avatarColors: [Color(0xFF059669), HomePalette.cyan],
    ),
  ];

  static const List<ReminderItem> _reminders = [
    ReminderItem(
      name: 'Vikram Desai',
      subtitle: 'Interested in Pearl Towers | 3 BHK',
      days: '5 days',
      status: 'No reply',
      color: Color(0xFFDC2626),
      icon: Icons.local_fire_department_rounded,
      iconBackground: Color(0xFFFEE2E2),
    ),
    ReminderItem(
      name: 'Sneha Joshi',
      subtitle: 'Site visit done | Lotus Heights',
      days: '3 days',
      status: 'Going cold',
      color: HomePalette.orange,
      icon: Icons.warning_amber_rounded,
      iconBackground: Color(0xFFFFEDD5),
    ),
    ReminderItem(
      name: 'Amit Pawar',
      subtitle: 'Negotiation pending | Sky Residences',
      days: '1 day',
      status: 'Follow up',
      color: Color(0xFFD97706),
      icon: Icons.schedule_rounded,
      iconBackground: Color(0xFFFEF9C3),
    ),
  ];

  static const List<DemandZoneItem> _zones = [
    DemandZoneItem(
      rank: '#1',
      area: 'Baner',
      level: 'High',
      widthFactor: .95,
      colors: [Color(0xFFEF4444), HomePalette.orange],
    ),
    DemandZoneItem(
      rank: '#2',
      area: 'Hinjewadi',
      level: 'Hot',
      widthFactor: .78,
      colors: [HomePalette.orange, Color(0xFFF59E0B)],
    ),
    DemandZoneItem(
      rank: '#3',
      area: 'Kharadi',
      level: 'Good',
      widthFactor: .62,
      colors: [HomePalette.primary, Color(0xFFA855F7)],
    ),
    DemandZoneItem(
      rank: '#4',
      area: 'Wakad',
      level: 'Fair',
      widthFactor: .48,
      colors: [HomePalette.cyan, Color(0xFF0EA5E9)],
    ),
    DemandZoneItem(
      rank: '#5',
      area: 'Aundh',
      level: 'Steady',
      widthFactor: .35,
      colors: [Color(0xFF059669), HomePalette.green],
    ),
  ];

  static const List<RedevelopmentItem> _redevelopment = [
    RedevelopmentItem(
      name: 'Shivaji Nagar CHS',
      area: 'Shivaji Nagar | Est. 2027',
      progressText: '20% | Survey ongoing',
      progress: .20,
      status: 'Survey',
      statusBackground: Color(0xFFFEF9C3),
      statusColor: Color(0xFF92400E),
      icon: Icons.apartment_rounded,
      iconBackground: Color(0xFFFFEDD5),
    ),
    RedevelopmentItem(
      name: 'Prabhat Road Society',
      area: 'Deccan | Est. 2026',
      progressText: '55% | Tender floated',
      progress: .55,
      status: 'Approved',
      statusBackground: Color(0xFFDCFCE7),
      statusColor: Color(0xFF166534),
      icon: Icons.assignment_rounded,
      iconBackground: Color(0xFFDBEAFE),
    ),
    RedevelopmentItem(
      name: 'Koregaon Park Flats',
      area: 'Koregaon Park | Est. 2025',
      progressText: '80% | Under demo',
      progress: .80,
      status: 'Demolition',
      statusBackground: Color(0xFFFEE2E2),
      statusColor: Color(0xFFDC2626),
      icon: Icons.domain_rounded,
      iconBackground: Color(0xFFEDE9FE),
    ),
    RedevelopmentItem(
      name: 'Sadashiv Peth CHS',
      area: 'Sadashiv Peth | Est. 2028',
      progressText: '10% | Initial survey',
      progress: .10,
      status: 'Survey',
      statusBackground: Color(0xFFFEF9C3),
      statusColor: Color(0xFF92400E),
      icon: Icons.location_city_rounded,
      iconBackground: Color(0xFFFFEDD5),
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
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Stats',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w800,
                                      color: HomePalette.textPrimary,
                                    ),
                                  ),
                                  SizedBox(height: 2),
                                  Text(
                                    'April 2026 | Pune',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w500,
                                      color: HomePalette.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(14),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Color(0x1A7850FF),
                                      blurRadius: 12,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.calendar_month_rounded,
                                  size: 18,
                                  color: HomePalette.textPrimary,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          const StatsStatusRow(items: _statuses),
                          const SizedBox(height: 16),
                          const TopPerformingListingCard(),
                          const SizedBox(height: 16),
                          const StatsSectionHeader(
                            title: 'Lead Conversion',
                            action: 'Details >',
                          ),
                          const SizedBox(height: 10),
                          const LeadFunnelCard(items: _funnelItems),
                          const SizedBox(height: 16),
                          const StatsSectionHeader(
                            title: 'Price Movement',
                            action: 'See all >',
                          ),
                          const SizedBox(height: 10),
                          const PriceMovementRow(items: _priceMovement),
                          const SizedBox(height: 16),
                          const StatsSectionHeader(
                            title: 'Client Sentiment',
                            action: 'All Reviews >',
                          ),
                          const SizedBox(height: 10),
                          const ClientSentimentCard(reviews: _reviews),
                          const SizedBox(height: 16),
                          const StatsSectionHeader(
                            title: 'Follow-up Reminders',
                            action: 'View all >',
                          ),
                          const SizedBox(height: 10),
                          const ReminderCard(items: _reminders),
                          const SizedBox(height: 16),
                          const StatsSectionHeader(
                            title: 'Hot Demand Zones',
                            action: 'This week >',
                          ),
                          const SizedBox(height: 10),
                          const DemandZonesCard(items: _zones),
                          const SizedBox(height: 16),
                          const StatsSectionHeader(
                            title: 'Redevelopment Tracker',
                            action: 'All projects >',
                          ),
                          const SizedBox(height: 10),
                          const RedevelopmentRow(items: _redevelopment),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            HomeBottomNav(
              selectedIndex: 2,
              onTap: (index) {
                if (index == 0) {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute<void>(builder: (_) => const HomeView()),
                  );
                } else if (index == 1) {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute<void>(builder: (_) => const ExploreScreen()),
                  );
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
