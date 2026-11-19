import 'package:flutter/material.dart';
import 'package:statless/pages/login_page.dart';
import 'package:statless/pages/onboarding_page.dart';
import 'package:statless/pages/splash_page.dart';
import 'package:statless/theme/app_theme.dart';
import 'package:statless/pages/home_page.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode themeMode = ThemeMode.system;

  void changeTheme(bool isDark) {
    setState(() {
      themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      themeMode: themeMode,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashPage(),
        '/onboarding': (context) => const OnboardingPage(),
        '/login': (context) => const Login(),
        '/home': (context) => HomePage(onThemeChanged: changeTheme),
      },
    );
  }
}

   

