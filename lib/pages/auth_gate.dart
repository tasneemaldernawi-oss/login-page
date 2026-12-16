import 'package:flutter/material.dart';
import 'package:statless/pages/home_page.dart';
import 'package:statless/pages/login_page.dart';
import 'package:provider/provider.dart';
import 'package:statless/providers/user_provider.dart';


class AuthGate extends StatelessWidget {
  const AuthGate({super.key});


  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user;
    return user != null ? const HomePage() : const Login();
   
  }
}