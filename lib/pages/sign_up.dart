import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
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
                  Text(
                    context.tr('signup.title'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    context.tr('signup.subtitle'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16, color: AppTheme.textSecondary),
                  ),
                  const SizedBox(height: 32),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Apptextfield(label: context.tr('signup.full_name'), icon: Icons.person),
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Apptextfield(label: context.tr('signup.email'), icon: Icons.email),
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Apptextfield(label: context.tr('signup.password'), icon: Icons.lock, isPassword: true),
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
                    child: Container(
                      width: double.infinity,
                      child: AppButton(
                        text: context.tr('signup.button'),
                        onPressed: () {
                          //
                        },
                      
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