import 'package:flutter/material.dart';
import 'package:plant_app/core/storage/app_storage.dart';
import 'package:plant_app/core/theme/app_theme.dart';
import 'package:plant_app/features/home/presentation/pages/home_page.dart';
import 'package:plant_app/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize storage
  final prefs = await SharedPreferences.getInstance();
  final appStorage = AppStorage(prefs);

  runApp(MyApp(appStorage: appStorage));
}

class MyApp extends StatelessWidget {
  final AppStorage appStorage;

  const MyApp({super.key, required this.appStorage});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PlantApp',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: _getInitialPage(),
    );
  }

  Widget _getInitialPage() {
    // Check if user has completed onboarding
    if (appStorage.hasCompletedOnboarding) {
      return const HomePage();
    } else {
      return const OnboardingPage();
    }
  }
}
