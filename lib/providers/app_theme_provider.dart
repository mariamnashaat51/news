import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// TODO: key
class SharedPrefsKeys {
  static const String themeKey = 'theme_mode';
}

class AppThemeProvider extends ChangeNotifier {
  // TODO: data - function
  ThemeMode appTheme = ThemeMode.dark;

  Future<void> changeTheme(ThemeMode newTheme) async {
    if (newTheme == appTheme) {
      return;
    }
    appTheme = newTheme;
    notifyListeners();

    await saveTheme();
  }

  // TODO: save data - write data
  Future<void> saveTheme() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool(SharedPrefsKeys.themeKey, appTheme == ThemeMode.dark);
  }

  // TODO: get data - read data
  Future<void> getTheme() async {
    final prefs = await SharedPreferences.getInstance();

    final isDark = prefs.getBool(SharedPrefsKeys.themeKey) ?? true;

    appTheme = isDark ? ThemeMode.dark : ThemeMode.light;

    notifyListeners();
  }

  bool isDarkMode() {
    return appTheme == ThemeMode.dark; // when calling ==> isDarkMode()
  }

  bool get isDark => appTheme == ThemeMode.dark; // when calling ==> isDark
}
