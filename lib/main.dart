import 'package:flutter/material.dart';
import 'package:statless/pages/login_page.dart';
import 'package:statless/pages/onboarding_page.dart';



void main() {
  runApp(MaterialApp(
    initialRoute: '/',
    routes: {
      '/':(context) => const Login(),
      '/onboarding':(context) => const OnboardingPage(),
      
    },
  ));
}
