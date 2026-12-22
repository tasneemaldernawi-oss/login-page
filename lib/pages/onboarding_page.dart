import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:easy_localization/easy_localization.dart';

void _goToLogin(BuildContext context) {
  Navigator.pushReplacementNamed(context, '/auth');
}

PageViewModel pageViewModel(
  BuildContext context,
  String title,
  String body,
  String imagePath,
) {
  return PageViewModel(
    title: title,
    body: body,
    image: Center(child: Image.asset(imagePath, width: 350)),
    decoration: PageDecoration(
      titleTextStyle: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Theme.of(context).colorScheme.onSurface,
      ),
      bodyTextStyle: TextStyle(
        fontSize: 16,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
      imagePadding: const EdgeInsets.all(24),
    ),
  );
}

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IntroductionScreen(
        globalBackgroundColor: Theme.of(context).scaffoldBackgroundColor,
        pages: [
          pageViewModel(
            context,
            context.tr('onboarding.title1'),
            context.tr('onboarding.body1'),
            'assets/images/onboarding_1_discover.png',
          ),
          pageViewModel(
            context,
            context.tr('onboarding.title2'),
            context.tr('onboarding.body2'),
            'assets/images/onboarding_2_order.png',
          ),
          pageViewModel(
            context,
            context.tr('onboarding.title3'),
            context.tr('onboarding.body3'),
            'assets/images/onboarding_3_delivery.png',
          ),
        ],
        showSkipButton: true,
        skip: Text(
          context.tr('onboarding.skip'),
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        next: Icon(
          Icons.arrow_forward,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
        done: Text(
          context.tr('onboarding.start'),
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.bold,
          ),
        ),
        onSkip: () => _goToLogin(context),
        onDone: () => _goToLogin(context),
        dotsDecorator: DotsDecorator(
          activeColor: Theme.of(context).colorScheme.onSurfaceVariant,
        ), //to change the bottom bar color
      ),
    );
  }
}
