import 'package:buildorado/core/routes/app_router.dart';
import 'package:buildorado/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const Buildorado());
}

class Buildorado extends StatelessWidget {
  const Buildorado({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: AppRouter.initialRoute,
      routes: AppRouter.routes,
    );
  }
}
