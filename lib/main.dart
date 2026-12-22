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
import 'package:provider/provider.dart';
import 'package:statless/providers/theme_provider.dart';
import 'package:statless/providers/user_provider.dart';
import 'package:statless/providers/language_provider.dart';
import 'package:statless/providers/products_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  //pause untill these two are ready, then show the app
  await EasyLocalization.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: MultiProvider(
        providers: [
          //create one shared instace of a class that every widget below can read
          ChangeNotifierProvider(create: (context) => ThemeProvider()),
          ChangeNotifierProvider(create: (context) => UserProvider()),
          ChangeNotifierProvider(create: (context) => LanguageProvider(context.locale)),
          ChangeNotifierProvider(create: (context) => ProductsProvider()..loadProducts()),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<ThemeProvider>().themeMode;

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
        '/auth': (context) => const AuthGate(),
        '/onboarding': (context) => const OnboardingPage(),
        '/login': (context) => const Login(),
        '/signup': (context) => const Signup(),
        '/home': (context) => const HomePage(),
      },
    );
  }
}
