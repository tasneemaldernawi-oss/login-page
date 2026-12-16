import 'package:flutter/material.dart';
import 'package:statless/pages/login_page.dart';
import 'package:statless/pages/onboarding_page.dart';
import 'package:statless/pages/sign_up.dart';
import 'package:statless/pages/splash_page.dart';
import 'package:statless/theme/app_theme.dart';
import 'package:statless/pages/home_page.dart';
import 'package:easy_localization/easy_localization.dart'; 
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:statless/pages/auth_gate.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
  EasyLocalization(
    supportedLocales: const [Locale('en'), Locale('ar')],
    path: 'assets/translations',
    fallbackLocale: const Locale('en'),
    child: const MyApp(),
  ),
  );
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
      localizationsDelegates: context.localizationDelegates, 
      supportedLocales: context.supportedLocales,           
      locale: context.locale,
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      themeMode: themeMode,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashPage(),
        '/auth': (context) => AuthGate(onThemeChanged: changeTheme),
        '/onboarding': (context) => const OnboardingPage(),
        '/login': (context) => const Login(),
        '/signup': (context)=> const Signup(),
        '/home': (context) => HomePage(onThemeChanged: changeTheme),
      },
    );
  }
}



   

