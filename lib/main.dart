import 'package:flutter/material.dart';
import 'app_router.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = AppRouter.router;

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Alassane Samaké — Portfolio',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2563EB),
          brightness: Brightness.dark, // ✅ aligne les deux
        ),
        primaryColor: const Color(0xFF2563EB),
        scaffoldBackgroundColor: const Color(0xFF0a0f1a),
        textTheme: Typography.whiteMountainView,
      ),

      routerConfig: router,
    );
  }
}
// √ Built build\app\outputs\flutter-apk\app-release.apk (20.0MB)