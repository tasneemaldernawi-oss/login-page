import 'package:flutter_animate/flutter_animate.dart';
import 'package:easy_localization/easy_localization.dart';

import 'package:flutter/material.dart';
import 'package:statless/pages/onboarding_page.dart';

class SplashPage extends StatefulWidget{
  
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  bool _isBig = false;
  
  @override
  void initState(){
    super.initState();

    //starting the animation
    Future.delayed(const Duration(milliseconds: 300), () {
      setState(() {
        _isBig = true;
      });
    });


    //after 3 seconds go to the onboarding page
    Future.delayed(const Duration(seconds: 3), () {
      if(mounted){
        Navigator.pushReplacement(context, MaterialPageRoute(builder: ((context) => const OnboardingPage())));
      }
    }
    );

  }
  @override 
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          
            Image.asset('assets/images/fa_logo_sage_green_transparent.png', width: 150,)
            .animate().fadeIn(duration: 800.ms)
            .scale(
              begin: Offset(0.5, 0.5),
              curve: Curves.easeOutBack,
            ),

            const SizedBox(height: 20),
            const Text(
              'Fa Store',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            )
            .animate()
            .fadeIn(delay: 500.ms, duration: 600.ms)
            .slideY(begin: 0.5),

            Text(
              context.tr('splash.subtitle'),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.normal),
            )
            .animate()
            .fadeIn(delay: 800.ms, duration: 600.ms)
            .slideY(begin: 0.5)


          ],
        ),
      ),
    );
 
  }
}
