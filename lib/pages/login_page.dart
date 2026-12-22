import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:statless/widgets/app_text_field.dart';
import 'package:statless/widgets/app_button.dart';
import 'package:statless/widgets/app_message.dart';
import 'package:statless/services/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  //free the controllers when the page closes
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> login() async {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      showAppMessage(context, 'auth.empty_fields');
      return;
    }

    try {
      //when this works, AuthGate opens the home page
      await AuthService().signIn(email, password);
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      showAppMessage(context, AuthService.errorKey(e.code));
    }
  }

  Future<void> loginWithGoogle() async {
    try {
      await AuthService().signInWithGoogle();
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      showAppMessage(context, AuthService.errorKey(e.code));
    }
  }

  Future<void> forgotPassword() async {
    final email = emailController.text.trim();

    if (email.isEmpty) {
      showAppMessage(context, 'auth.enter_email');
      return;
    }

    try {
      await AuthService().resetPassword(email);
      if (!mounted) return;
      showAppMessage(context, 'auth.reset_sent');
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      showAppMessage(context, AuthService.errorKey(e.code));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(25.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 40),
                Image.asset(
                  'assets/images/fa_logo_sage_green_transparent.png',
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                ),
                const SizedBox(height: 24),
                Text(
                  context.tr('login.title'),
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  context.tr('login.subtitle'),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 32),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Apptextfield(
                    label: context.tr('login.email'),
                    icon: Icons.email,
                    controller: emailController,
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Apptextfield(
                    label: context.tr('login.password'),
                    icon: Icons.lock,
                    isPassword: true,
                    controller: passwordController,
                  ),
                ),
                const SizedBox(height: 24),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: TextButton(
                      onPressed: forgotPassword,
                      child: Text(context.tr('login.forgot')),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Padding(
                  //to prevent the button from touching the edges of the container
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: SizedBox(
                    width: double.maxFinite,
                    child: AppButton(
                      text: context.tr('login.button'),
                      onPressed: login,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: loginWithGoogle,
                  icon: Image.asset('assets/images/google_logo.png', height: 24),
                  label: Text(context.tr('login.google')),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(context.tr('login.no_account')),
                    TextButton(
                      child: Text(context.tr('login.sign_up')),
                      onPressed: () {
                        Navigator.pushNamed(context, '/signup');
                      },
                    ),
                  ],
                ),
                SizedBox(height: 20),

                //
              ],
            ),
          ),
        ),
      ),
    );
  }
}
