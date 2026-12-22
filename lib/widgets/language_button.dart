import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:statless/providers/language_provider.dart';

class LanguageButton extends StatelessWidget {
  const LanguageButton({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isArabic = context.watch<LanguageProvider>().isArabic;

    return TextButton.icon(
      onPressed: () {
        final newLocale = isArabic ? const Locale('en') : const Locale('ar');
        //remembers the language in the provider
        context.read<LanguageProvider>().changeLanguage(newLocale);
        //changes the language
        context.setLocale(newLocale);
      },
      icon: const Icon(Icons.language),
      label: Text(isArabic ? 'English' : 'العربية'),
    );
  }
}
