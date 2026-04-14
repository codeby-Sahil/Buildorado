import 'package:buildorado/core/routes/app_routes.dart';
import 'package:buildorado/features/home/presentation/home_palette.dart';
import 'package:buildorado/features/home/presentation/widgets/home_bottom_nav.dart';
import 'package:buildorado/features/login/presentation/login_screen.dart';
import 'package:buildorado/features/profile/presentation/models/profile_models.dart';
import 'package:buildorado/features/profile/presentation/widgets/edit_profile_sheet.dart';
import 'package:buildorado/features/profile/presentation/widgets/profile_header_card.dart';
import 'package:buildorado/features/profile/presentation/widgets/profile_menu_section.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  static const routeName = AppRoutes.profile;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const List<ProfileStatItem> _stats = [
    ProfileStatItem(value: '24', label: 'Listings'),
    ProfileStatItem(value: '7', label: 'Deals'),
    ProfileStatItem(value: '4.9★', label: 'Rating'),
    ProfileStatItem(value: '38', label: 'Leads'),
  ];

  static const List<EditProfileFieldData> _fields = [
    EditProfileFieldData(
      label: 'Full Name',
      icon: Icons.person_rounded,
      value: 'William Vangances',
    ),
    EditProfileFieldData(
      label: 'Phone',
      icon: Icons.smartphone_rounded,
      value: '+91 98765 43210',
    ),
    EditProfileFieldData(
      label: 'Email',
      icon: Icons.mail_rounded,
      value: 'Will@buildoro.in',
    ),
    EditProfileFieldData(
      label: 'City',
      icon: Icons.location_on_rounded,
      value: 'Pune, Maharashtra',
    ),
  ];

  static const List<ProfileMenuItemData> _accountItems = [
    ProfileMenuItemData(
      icon: Icons.person_rounded,
      title: 'Edit Profile',
      subtitle: 'Name, photo, bio',
      colors: [HomePalette.lilac, Color(0xFFDDD6FE)],
    ),
    ProfileMenuItemData(
      icon: Icons.lock_rounded,
      title: 'Change Password',
      subtitle: 'Last changed 3 months ago',
      colors: [HomePalette.sky, Color(0xFFBFDBFE)],
    ),
    ProfileMenuItemData(
      icon: Icons.link_rounded,
      title: 'Linked Accounts',
      subtitle: 'Google | WhatsApp',
      colors: [Color(0xFFCFFAFE), Color(0xFFA5F3FC)],
      badge: '2 Active',
      badgeColors: [HomePalette.primary, Color(0xFFA855F7)],
    ),
  ];

  static const List<ProfileMenuItemData> _supportItems = [
    ProfileMenuItemData(
      icon: Icons.support_agent_rounded,
      title: 'Help & Support',
      subtitle: 'Chat, call, FAQ',
      colors: [Color(0xFFCFFAFE), Color(0xFFA5F3FC)],
    ),
    ProfileMenuItemData(
      icon: Icons.star_rounded,
      title: 'Rate Buildoro',
      subtitle: 'Share your feedback',
      colors: [HomePalette.peach, Color(0xFFFED7AA)],
    ),
  ];

  late List<ProfileMenuItemData> _notificationItems;
  late List<ProfileMenuItemData> _preferenceItems;

  @override
  void initState() {
    super.initState();
    _notificationItems = const [
      ProfileMenuItemData(
        icon: Icons.notifications_rounded,
        title: 'Push Notifications',
        subtitle: 'New leads & inquiries',
        colors: [HomePalette.peach, Color(0xFFFED7AA)],
        hasChevron: false,
        toggleValue: true,
      ),
      ProfileMenuItemData(
        icon: Icons.email_rounded,
        title: 'Email Alerts',
        subtitle: 'Daily summary digest',
        colors: [HomePalette.pink, Color(0xFFFBCFE8)],
        hasChevron: false,
        toggleValue: true,
      ),
      ProfileMenuItemData(
        icon: Icons.chat_rounded,
        title: 'WhatsApp Updates',
        subtitle: 'Deal alerts via WA',
        colors: [HomePalette.mint, Color(0xFFBBF7D0)],
        hasChevron: false,
        toggleValue: false,
      ),
    ];
    _preferenceItems = const [
      ProfileMenuItemData(
        icon: Icons.language_rounded,
        title: 'Language',
        subtitle: 'English (India)',
        colors: [HomePalette.lilac, Color(0xFFDDD6FE)],
      ),
      ProfileMenuItemData(
        icon: Icons.location_on_rounded,
        title: 'Default City',
        subtitle: 'Pune, Maharashtra',
        colors: [HomePalette.sky, Color(0xFFBFDBFE)],
        badge: 'Change',
        badgeColors: [Color(0xFFF59E0B), HomePalette.orange],
      ),
      ProfileMenuItemData(
        icon: Icons.dark_mode_rounded,
        title: 'Dark Mode',
        subtitle: 'App appearance',
        colors: [HomePalette.mint, Color(0xFFBBF7D0)],
        hasChevron: false,
        toggleValue: false,
      ),
    ];
  }

  void _openEditSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const EditProfileSheet(fields: _fields),
    );
  }

  void _updateNotificationItem(int index, bool value) {
    setState(() {
      final item = _notificationItems[index];
      _notificationItems[index] = ProfileMenuItemData(
        icon: item.icon,
        title: item.title,
        subtitle: item.subtitle,
        colors: item.colors,
        badge: item.badge,
        badgeColors: item.badgeColors,
        hasChevron: item.hasChevron,
        toggleValue: value,
      );
    });
  }

  void _updatePreferenceItem(int index, bool value) {
    setState(() {
      final item = _preferenceItems[index];
      _preferenceItems[index] = ProfileMenuItemData(
        icon: item.icon,
        title: item.title,
        subtitle: item.subtitle,
        colors: item.colors,
        badge: item.badge,
        badgeColors: item.badgeColors,
        hasChevron: item.hasChevron,
        toggleValue: value,
      );
    });
  }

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
                    padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Profile',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  color: HomePalette.textPrimary,
                                ),
                              ),
                              Container(
                                height: 42,
                                width: 42,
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
                                  Icons.settings_rounded,
                                  size: 18,
                                  color: HomePalette.textPrimary,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 18),
                          ProfileHeaderCard(
                            stats: _stats,
                            onEdit: _openEditSheet,
                          ),
                          const SizedBox(height: 20),
                          ProfileMenuSection(
                            title: 'Account',
                            items: _accountItems,
                            onItemTap: (index) {
                              if (index == 0) {
                                _openEditSheet();
                              }
                            },
                          ),
                          const SizedBox(height: 18),
                          ProfileMenuSection(
                            title: 'Notifications',
                            items: _notificationItems,
                            onToggleChanged: _updateNotificationItem,
                          ),
                          const SizedBox(height: 18),
                          ProfileMenuSection(
                            title: 'Preferences',
                            items: _preferenceItems,
                            onToggleChanged: _updatePreferenceItem,
                          ),
                          const SizedBox(height: 18),
                          const ProfileMenuSection(
                            title: 'Support',
                            items: _supportItems,
                          ),
                          const SizedBox(height: 18),
                          GestureDetector(
                            onTap: () {
                              Navigator.of(context).pushAndRemoveUntil(
                                MaterialPageRoute<void>(
                                  builder: (_) => const LoginScreen(),
                                ),
                                (route) => false,
                              );
                            },
                            child: Container(
                              height: 52,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(
                                  color: HomePalette.divider,
                                  width: 2,
                                ),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color(0x14EF4444),
                                    blurRadius: 14,
                                    offset: Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.logout_rounded,
                                    size: 18,
                                    color: HomePalette.red,
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    'Logout',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      color: HomePalette.red,
                                    ),
                                  ),
                                ],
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
              selectedIndex: 3,
              onTap: (index) {
                if (index == 0) {
                  Navigator.of(context).pop();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
