import 'package:flutter/material.dart';
import 'package:statless/pages/login_page.dart';
import 'package:statless/pages/onboarding_page.dart';
import 'package:statless/pages/splash_page.dart';
import 'package:statless/theme/app_theme.dart';
import 'package:statless/pages/home_page.dart';


void main() {
  runApp(MaterialApp(
    theme: buildTheme(Brightness.light),
    initialRoute: '/',
    routes: {
      '/': (context) => const SplashPage(),
      '/onboarding': (context) => const OnboardingPage(),
      '/login': (context) => const Login(),
      '/home' :(context) =>  HomePage(),
    },
  ));
}

   

