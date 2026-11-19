import 'package:flutter/material.dart';
import 'package:statless/widgets/app_text_field.dart';
import 'package:statless/widgets/app_button.dart';
import 'package:statless/theme/app_theme.dart';

class Signup extends StatelessWidget {
  const Signup({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.background,
         
      ),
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
                  const Text(
                    'Create Account',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Please sign up to continue',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: AppTheme.textSecondary),
                  ),
                  const SizedBox(height: 32),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: const Apptextfield(label: 'Full Name', icon: Icons.person),
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: const Apptextfield(label: 'Email', icon: Icons.email),
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: const Apptextfield(label: 'Password', icon: Icons.lock, isPassword: true),
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: const Apptextfield(label: 'Confirm Password', icon: Icons.lock, isPassword: true),
                  ),
                  const SizedBox(height: 24),
                  //to make the button have the full width
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Container(
                      width: double.infinity,
                      child: AppButton(
                        text: 'Create Account',
                        onPressed: () {
                          //
                        },
                      
                      ),
                    ),
                  ),
                  
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Already have an account?'),
                      //back to the login page
                      TextButton(
                        child: Text('Login'),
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