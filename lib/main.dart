import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';
import 'screens/onboarding/onboarding_screen.dart';
import 'screens/home/home_screen.dart';

final ValueNotifier<bool> themeNotifier = ValueNotifier(false);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  final prefs = await SharedPreferences.getInstance();
  final hasCompletedOnboarding = prefs.getBool('onboarding_complete') ?? false;
  final isMinimal = prefs.getBool('is_minimal_theme') ?? false;
  
  if (isMinimal) {
    AppColors.setMinimalTheme();
  } else {
    AppColors.setDarkTheme();
  }
  themeNotifier.value = isMinimal;

  runApp(AppEfivon(hasCompletedOnboarding: hasCompletedOnboarding));
}

class AppEfivon extends StatelessWidget {
  final bool hasCompletedOnboarding;

  const AppEfivon({super.key, required this.hasCompletedOnboarding});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: themeNotifier,
      builder: (context, isMinimal, child) {
        SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: isMinimal ? Brightness.dark : Brightness.light,
        ));
        
        return MaterialApp(
          title: 'AppEfivon',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.currentTheme,
          home: const SplashScreen(),
          routes: {
            '/onboarding': (context) => const OnboardingScreen(),
            '/home': (context) => const HomeScreen(),
          },
        );
      },
    );
  }
}
