import 'package:flutter/material.dart';
import 'package:statless/widgets/app_text_field.dart';
import 'package:statless/widgets/app_button.dart';


class Signup extends StatelessWidget {
  const Signup({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 255, 244, 244),
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 255, 244, 244),
         
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          
          child: Padding(
            
            padding: const EdgeInsets.all(25.0),
            child: Container(
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 252, 247, 240),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Color.fromARGB(255, 239, 240, 233),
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
                    style: TextStyle(fontSize: 16, color: Colors.grey),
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
                        style: TextButton.styleFrom(
                          foregroundColor: const Color.fromARGB(255, 125, 126, 87),
                          textStyle: const TextStyle(fontWeight: FontWeight.bold),
                        ),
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
      ),
    );
      
  }
}