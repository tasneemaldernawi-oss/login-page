import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:statless/widgets/app_text_field.dart';
import 'package:statless/widgets/app_button.dart';
import 'package:statless/services/auth_service.dart';


class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  Future<void> createAccount() async {
    try {
      await AuthService().signUp(
        emailController.text.trim(), 
        passwordController.text,
      );
      if (!mounted) return;
      Navigator.pop(context);
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      // Handle sign-up error
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? 'Sign up failed')),
      );
    }
    
      
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          
          child: Padding(
            
            padding: const EdgeInsets.all(25.0),
           
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
               
                  Image.asset(
                    'assets/images/fa_logo_sage_green_transparent.png',
                    width: 200,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    context.tr('signup.title'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    context.tr('signup.subtitle'),
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: Theme.of(context).colorScheme.onSurfaceVariant),
                  ),
                  const SizedBox(height: 32),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Apptextfield(label: context.tr('signup.full_name'), icon: Icons.person),
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Apptextfield(label: context.tr('signup.email'), icon: Icons.email, controller: emailController),
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Apptextfield(label: context.tr('signup.password'), icon: Icons.lock, isPassword: true, controller: passwordController),
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Apptextfield(label: context.tr('signup.confirm_password'), icon: Icons.lock, isPassword: true),
                  ),
                  const SizedBox(height: 24),
                  //to make the button have the full width
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: SizedBox(
                      width: double.infinity,
                      child: AppButton(
                        text: context.tr('signup.button'),
                        onPressed: createAccount,
                      
                      ),
                    ),
                  ),
                  
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(context.tr('signup.have_account')),
                      //back to the login page
                      TextButton(
                        child: Text(context.tr('signup.login')),
                        onPressed: (){
                        Navigator.pop(context);
                      }),
                    ],
                    
                  ),
                  SizedBox(height: 20),
                ],
                
              ),
            ),
          ),
        ),
      );
    
      
  }
}