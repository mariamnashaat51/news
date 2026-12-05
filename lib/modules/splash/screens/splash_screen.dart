import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:news/core/utils/app_assets.dart';
import 'package:news/core/utils/app_routes.dart';
import 'package:news/core/utils/app_utils.dart';
import 'package:news/providers/app_theme_provider.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double width = context.width;
    AppThemeProvider appThemeProvider = Provider.of<AppThemeProvider>(context);
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: ZoomIn(
                duration: Duration(seconds: 2),
                child: Image.asset(
                  appThemeProvider.isDark
                      ? AppAssets.logoInDark
                      : AppAssets.logoInLight,
                ),
              ),
            ),
            FadeInUp(
              onFinish: (direction) {
                Navigator.of(context)
                    .pushReplacementNamed(AppRoutes.layoutRouteName);
              },
              delay: Duration(seconds: 2),
              child: Image.asset(
                appThemeProvider.isDark
                    ? AppAssets.brandingInDark
                    : AppAssets.brandingInLight,
                width: width * 0.8,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
