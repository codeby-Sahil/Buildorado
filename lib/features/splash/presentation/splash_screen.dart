import 'dart:async';

import 'package:buildorado/core/routes/app_routes.dart';
import 'package:buildorado/features/login/presentation/login_screen.dart';
import 'package:buildorado/features/splash/presentation/models/splash_models.dart';
import 'package:buildorado/features/splash/presentation/widgets/splash_background.dart';
import 'package:buildorado/features/splash/presentation/widgets/splash_branding.dart';
import 'package:buildorado/features/splash/presentation/widgets/splash_loader_section.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const routeName = AppRoutes.splash;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  static const List<SplashOrbModel> _orbs = [
    SplashOrbModel(
      size: 480,
      colors: [Color(0x8C7C3AED), Color(0x1A7C3AED), Colors.transparent],
      top: -120,
      left: -60,
      right: -60,
    ),
    SplashOrbModel(
      size: 320,
      colors: [Color(0x6606B6D4), Color(0x1406B6D4), Colors.transparent],
      left: -60,
      bottom: 60,
    ),
    SplashOrbModel(
      size: 260,
      colors: [Color(0x662563EB), Color(0x142563EB), Colors.transparent],
      right: -40,
      bottom: 80,
    ),
    SplashOrbModel(
      size: 180,
      colors: [Color(0x59A855F7), Colors.transparent, Colors.transparent],
      left: 24,
      top: 300,
    ),
  ];

  static const List<SplashRayModel> _rays = [
    SplashRayModel(
      endXFactor: .30,
      color: Color(0x2E7C3AED),
      width: 80,
      endYFactor: 1,
    ),
    SplashRayModel(
      endXFactor: .70,
      color: Color(0x1F06B6D4),
      width: 60,
      endYFactor: 1,
    ),
    SplashRayModel(
      endXFactor: .20,
      color: Color(0x1F7C3AED),
      width: 30,
      endYFactor: .8,
    ),
    SplashRayModel(
      endXFactor: .80,
      color: Color(0x1F06B6D4),
      width: 25,
      endYFactor: .8,
    ),
    SplashRayModel(
      endXFactor: .50,
      color: Color(0x14A855F7),
      width: 50,
      endYFactor: 1,
    ),
  ];

  static final List<SplashParticleModel> _particles = List.generate(28, (
    index,
  ) {
    final left = (index * 37 % 100) / 100;
    final top = (index * 19 % 100) / 100;
    final size = 1.0 + (index % 3).toDouble();
    final duration = Duration(milliseconds: 3000 + (index % 5) * 800);
    final delay = Duration(milliseconds: (index % 7) * 350);
    final color = index.isEven
        ? const Color(0xCCC4B5FD)
        : const Color(0xCC67E8F9);

    return SplashParticleModel(
      leftFactor: left,
      topFactor: top,
      size: size,
      duration: duration,
      delay: delay,
      color: color,
    );
  });

  late final AnimationController _rotationController;
  late final AnimationController _glowController;
  late final AnimationController _loaderController;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
    _loaderController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    )..forward();

    _timer = Timer(const Duration(milliseconds: 2800), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacementNamed(LoginScreen.routeName);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _rotationController.dispose();
    _glowController.dispose();
    _loaderController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final glowScale = Tween<double>(begin: .95, end: 1.1).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );

    return Scaffold(
      backgroundColor: const Color(0xFF0A0015),
      body: Stack(
        children: [
          Positioned.fill(
            child: SplashBackground(
              orbs: _orbs,
              rays: _rays,
              particles: _particles,
            ),
          ),
          Positioned.fill(
            child: SafeArea(
              child: Column(
                children: [
                  const Spacer(),
                  Transform.translate(
                    offset: const Offset(0, -200),
                    child: SplashBranding(
                      rotation: _rotationController,
                      glowAnimation: glowScale,
                    ),
                  ),
                  const Spacer(),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 48),
                    child: SplashLoaderSection(progress: _loaderController),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Text(
                      'v2.0.1',
                      style: TextStyle(
                        fontSize: 10,
                        letterSpacing: 1,
                        color: Colors.white.withValues(alpha: .2),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
