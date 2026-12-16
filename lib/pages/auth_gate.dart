import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:statless/pages/home_page.dart';
import 'package:statless/pages/login_page.dart';


class AuthGate extends StatelessWidget {
  const AuthGate({super.key, required this.onThemeChanged});

  final void Function(bool) onThemeChanged;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      initialData: FirebaseAuth.instance.currentUser,
      builder: (context, snapshot) {
        if(snapshot.hasData) {
          return HomePage(onThemeChanged: onThemeChanged);
        }
          return const Login();
        
        
      },
    );
  }
}