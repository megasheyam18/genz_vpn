import 'package:flutter/material.dart';
import '../presentation/splash_screen/splash_screen.dart';
import '../presentation/settings_screen/settings_screen.dart';
import '../presentation/browser_screen/browser_screen.dart';
import '../presentation/onboarding_flow/onboarding_flow.dart';
import '../presentation/saved_pages_screen/saved_pages_screen.dart';
import '../presentation/home_screen/home_screen.dart';

class AppRoutes {
  // TODO: Add your routes here
  static const String initial = '/';
  static const String splash = '/splash-screen';
  static const String settings = '/settings-screen';
  static const String browser = '/browser-screen';
  static const String onboardingFlow = '/onboarding-flow';
  static const String saveds = '/saved-pages-screen';
  static const String home = '/home-screen';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const SplashScreen(),
    splash: (context) => const SplashScreen(),
    settings: (context) => const SettingsScreen(),
    browser: (context) => const BrowserScreen(),
    onboardingFlow: (context) => const OnboardingFlow(),
    saveds: (context) => const SavedPagesScreen(),
    home: (context) => const HomeScreen(),
    // TODO: Add your other routes here
  };
}
