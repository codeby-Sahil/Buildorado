import 'package:buildorado/core/routes/app_routes.dart';
import 'package:buildorado/features/home/presentation/home_palette.dart';
import 'package:buildorado/features/home/presentation/home_screen.dart';
import 'package:buildorado/features/login/presentation/models/login_models.dart';
import 'package:buildorado/features/login/presentation/widgets/login_step_dots.dart';
import 'package:buildorado/features/login/presentation/widgets/otp_step.dart';
import 'package:buildorado/features/login/presentation/widgets/signup_step.dart';
import 'package:buildorado/features/login/presentation/widgets/welcome_step.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  static const routeName = AppRoutes.login;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  int _step = 0;
  int _selectedRole = 0;

  static const List<WelcomeFeatureItem> _welcomeFeatures = [
    WelcomeFeatureItem(
      icon: Icons.verified_rounded,
      title: '100% Verified Listings',
      subtitle: 'RERA approved, fraud-free properties',
      colors: [HomePalette.lilac, Color(0xFFDDD6FE)],
    ),
    WelcomeFeatureItem(
      icon: Icons.show_chart_rounded,
      title: 'Smart Portfolio Analytics',
      subtitle: 'Track ROI, LTV and market trends live',
      colors: [HomePalette.sky, Color(0xFFBFDBFE)],
    ),
    WelcomeFeatureItem(
      icon: Icons.chat_bubble_rounded,
      title: 'Direct Builder Connect',
      subtitle: 'No middlemen, instant response',
      colors: [HomePalette.mint, Color(0xFFBBF7D0)],
    ),
  ];

  static const List<LoginRoleItem> _roles = [
    LoginRoleItem(
      icon: Icons.home_rounded,
      title: 'Buyer / Renter',
      subtitle: 'Looking for a property',
    ),
    LoginRoleItem(
      icon: Icons.location_city_rounded,
      title: 'Builder / Agent',
      subtitle: 'Selling or listing',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HomePalette.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 18),
              child: LoginStepDots(activeStep: _step),
            ),
            Expanded(
              child: IndexedStack(
                index: _step,
                children: [
                  WelcomeStep(
                    features: _welcomeFeatures,
                    onGetStarted: () => setState(() => _step = 1),
                    onExistingAccount: () => setState(() => _step = 1),
                  ),
                  SignupStep(
                    roles: _roles,
                    selectedRole: _selectedRole,
                    onRoleSelected: (index) => setState(() => _selectedRole = index),
                    onSendOtp: () => setState(() => _step = 2),
                  ),
                  OtpStep(
                    onVerify: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute<void>(
                          builder: (_) => const HomeView(),
                        ),
                      );
                    },
                    onChangeNumber: () => setState(() => _step = 1),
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
