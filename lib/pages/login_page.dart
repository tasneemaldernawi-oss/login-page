import 'package:flutter/material.dart';
import 'package:statless/pages/sign_up.dart';
import 'package:statless/widgets/app_text_field.dart';
import 'package:statless/widgets/app_button.dart';
import 'package:statless/theme/app_theme.dart';


class Login extends StatelessWidget {
  const Login({super.key});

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
                  const Text(
                    'Welcome Back',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Please sign in to continue',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color:AppTheme.textSecondary),
                  ),
                  const SizedBox(height: 32),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: const Apptextfield(label: 'Email', icon: Icons.email),
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: const Apptextfield(label: 'Password', icon: Icons.lock, isPassword: true),
                  ),
                  const SizedBox(height: 24),
                  
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                     
                      child: Text('Forgot Password?'),
                      onPressed: (){
                        // Handle forgot password logic here
                      },
                    ),
                  ),
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    //to prevent the button from touching the edges of the container
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Container(
                      width: double.maxFinite,
                      child: AppButton(  
                        text: 'Login',
                        onPressed: () {
                         Navigator.pushNamed(context, '/home');    
                        },
                      ),
                    ),
                  ),
          
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Don't have an account?"),
                      TextButton( 
                        child: Text('Sign up'),
                        onPressed: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=> const Signup()));
                      }),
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