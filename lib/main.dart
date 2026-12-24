import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:news/core/utils/app_routes.dart';
import 'package:news/core/utils/app_theme.dart';
import 'package:news/l10n/app_localizations.dart';
import 'package:news/providers/app_theme_provider.dart';
import 'package:news/ui/home_screen.dart';
import 'package:news/ui/splash/screens/splash_screen.dart';
import 'package:provider/provider.dart';

import 'providers/app_language_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final themeProvider = AppThemeProvider();
  await themeProvider.getTheme();

  final languageProvider = AppLanguageProvider();
  await languageProvider.getLanguage();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: themeProvider),
        ChangeNotifierProvider.value(value: languageProvider),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    AppThemeProvider themeProvider = Provider.of<AppThemeProvider>(context);
    AppLanguageProvider languageProvider = Provider.of<AppLanguageProvider>(
      context,
    );
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.splashRouteName,
      routes: {
        AppRoutes.splashRouteName: (context) => SplashScreen(),
        AppRoutes.layoutRouteName: (context) => HomeScreen(),
      },

      /// Theme
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.appTheme,

      /// Language
      locale: Locale(languageProvider.appLanguage),
      localizationsDelegates: [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}
