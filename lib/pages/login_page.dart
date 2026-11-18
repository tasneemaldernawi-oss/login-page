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
      backgroundColor: AppTheme.background,
      
      
      body: SafeArea(
        
        child: SingleChildScrollView(
        
          child: Padding(
            padding: const EdgeInsets.all(25.0),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppTheme.background,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppTheme.background,
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.5),
                    spreadRadius: 5,
                    blurRadius: 7,
                  ),
                ],
              ),
              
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
                    style: TextStyle(fontSize: 16, color: Colors.grey),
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
                      style: TextButton.styleFrom(
                        alignment: Alignment.centerRight,
                        foregroundColor: const Color.fromARGB(255, 123, 127, 52),
                        textStyle: TextStyle(fontWeight: FontWeight.normal) 
                      ),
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
                         //
                                  
                        },
                      ),
                    ),
                  ),
          
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Don't have an account?"),
                      TextButton( 
                        style: TextButton.styleFrom(
                          foregroundColor: const Color.fromARGB(255, 123, 127, 52),
                          textStyle: TextStyle(fontWeight: FontWeight.normal) 
                        ),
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
      ),
    );
      
  }
}