import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:plant_app/core/router/app_router.dart';
import 'package:plant_app/core/storage/app_storage.dart';
import 'package:plant_app/core/theme/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize storage
  final prefs = await SharedPreferences.getInstance();
  final appStorage = AppStorage(prefs);

  runApp(MyApp(appStorage: appStorage));
}

class MyApp extends StatefulWidget {
  final AppStorage appStorage;

  const MyApp({super.key, required this.appStorage});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final AppRouter _appRouter;

  @override
  void initState() {
    super.initState();
    _appRouter = AppRouter();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'PlantApp',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: _appRouter.config(
        deepLinkBuilder: (_) {
          // Determine initial route based on onboarding status
          if (widget.appStorage.hasCompletedOnboarding) {
            return DeepLink([const HomeRoute()]);
          } else {
            return DeepLink([const OnboardingRoute()]);
          }
        },
      ),
    );
  }
}
