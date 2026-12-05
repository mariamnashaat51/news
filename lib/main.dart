import 'package:flutter/material.dart';
import 'package:news/core/utils/app_routes.dart';
import 'package:news/core/utils/app_theme.dart';
import 'package:news/modules/layout/screens/layout_screen.dart';
import 'package:news/modules/splash/screens/splash_screen.dart';
import 'package:news/providers/app_theme_provider.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final themeProvider = AppThemeProvider();
  await themeProvider.getTheme();

  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider.value(value: themeProvider)],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    AppThemeProvider themeProvider = Provider.of<AppThemeProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.splashRouteName,
      routes: {
        AppRoutes.splashRouteName: (context) => SplashScreen(),
        AppRoutes.layoutRouteName: (context) => LayoutScreen(),
      },

      // Theme
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.appTheme,
    );
  }
}
