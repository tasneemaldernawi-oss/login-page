import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:statless/pages/login_page.dart';
import 'package:statless/theme/app_theme.dart';

 

void _goHome(BuildContext context){
  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const Login()),
  );
}

PageViewModel pageViewModel(String title, String body, String imagePath) {
  return PageViewModel(
    title: title,
    body: body,
    image: Center(
      child: Image.asset(imagePath, width: 350),
    ),
    decoration: const PageDecoration(
      titleTextStyle: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      bodyTextStyle: TextStyle(fontSize: 16),
      pageColor: AppTheme.background,
      imagePadding: EdgeInsets.all(24),
    ),
  );
}
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});
 

  @override
  Widget build(BuildContext context) {

    return IntroductionScreen(
      globalBackgroundColor: AppTheme.background, // to change the backgroung of the whole screen
      pages: [
        pageViewModel(context.tr('onboarding.title1'), context.tr('onboarding.body1'), 'assets/images/onboarding_1.png'),
        pageViewModel(context.tr('onboarding.title2'), context.tr('onboarding.body2'), 'assets/images/onboarding_2.png'),
        pageViewModel(context.tr('onboarding.title3'), context.tr('onboarding.body3'), 'assets/images/onboarding_3.png'),
      ],
      showSkipButton: true,
      skip: Text(context.tr('onboarding.skip'), style: TextStyle(color:AppTheme.textSecondary)),
      next: Icon(Icons.arrow_forward, color: AppTheme.textSecondary),
      done: Text(context.tr('onboarding.start'), style: TextStyle(color:AppTheme.textSecondary, fontWeight: FontWeight.bold)),
      onSkip: () => _goHome(context),
      onDone: () => _goHome(context),
      dotsDecorator: DotsDecorator(activeColor: AppTheme.textSecondary),  //to change the bottom bar color
   // dotsContainerDecorator: const BoxDecoration(
   //   color: Color(0xFFF5F1E8),
   //   ),
    );
  }
}
