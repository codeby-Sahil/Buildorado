import 'package:buildorado/core/routes/app_routes.dart';
import 'package:buildorado/features/explore/presentation/explore_screen.dart';
import 'package:buildorado/features/login/presentation/login_screen.dart';
import 'package:buildorado/features/profile/presentation/profile_screen.dart';
import 'package:buildorado/features/property_detail/presentation/property_detail_screen.dart';
import 'package:buildorado/features/splash/presentation/splash_screen.dart';
import 'package:buildorado/features/stats/presentation/stats_screen.dart';
import 'package:flutter/material.dart';

class AppRouter {
  AppRouter._();

  static String get initialRoute => AppRoutes.splash;

  static Map<String, WidgetBuilder> get routes => {
        AppRoutes.splash: (_) => const SplashScreen(),
        AppRoutes.login: (_) => const LoginScreen(),
        AppRoutes.explore: (_) => const ExploreScreen(),
        AppRoutes.stats: (_) => const StatsScreen(),
        AppRoutes.profile: (_) => const ProfileScreen(),
        AppRoutes.propertyDetail: (_) => const PropertyDetailScreen(),
      };
}
