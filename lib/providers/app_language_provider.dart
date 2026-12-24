import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguagePrefsKeys {
  static const String languageKey = 'app_language';
}

class AppLanguageProvider extends ChangeNotifier {
  String appLanguage = 'en';

  Future<void> changeLanguage(String newLanguage) async {
    if (newLanguage == appLanguage) {
      return;
    }

    appLanguage = newLanguage;
    notifyListeners();

    await saveLanguage();
  }

  // Save language
  Future<void> saveLanguage() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(LanguagePrefsKeys.languageKey, appLanguage);
  }

  // Get saved language
  Future<void> getLanguage() async {
    final prefs = await SharedPreferences.getInstance();

    appLanguage = prefs.getString(LanguagePrefsKeys.languageKey) ?? 'en';

    notifyListeners();
  }

  bool get isArabic => appLanguage == 'ar';
}
