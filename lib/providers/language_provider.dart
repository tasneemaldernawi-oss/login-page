import 'package:flutter/material.dart';

class LanguageProvider extends ChangeNotifier {
  LanguageProvider(this._locale);

  Locale _locale;
  bool get isArabic => _locale.languageCode == 'ar';
  
  void changeLanguage(Locale newLocale) {
    _locale = newLocale;
    notifyListeners();
  }
}