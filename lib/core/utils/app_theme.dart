import 'package:flutter/material.dart';
import 'package:news/core/utils/app_colors.dart';
import 'package:news/core/utils/app_styles.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.whiteColor,
    dividerColor: AppColors.blackColor,
    splashColor: AppColors.blackColor,
    appBarTheme: AppBarThemeData(
      backgroundColor: AppColors.whiteColor,
      foregroundColor: AppColors.blackColor,
    ),
    // tabBarTheme: TabBarThemeData(
    //   unselectedLabelStyle: AppStyles.medium14Black,
    //   labelStyle: AppStyles.bold16Black,
    //   indicatorColor: AppColors.blackColor,
    // ),
    textTheme: TextTheme(
      headlineLarge: AppStyles.medium20Black,
      headlineMedium: AppStyles.bold24White,
      labelLarge: AppStyles.medium24Black,
      titleLarge: AppStyles.bold16Black,
      titleMedium: AppStyles.medium14Black,
      bodySmall: AppStyles.medium14White,
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.blackColor,
    dividerColor: AppColors.whiteColor,
    splashColor: AppColors.whiteColor,
    appBarTheme: AppBarThemeData(
      backgroundColor: AppColors.blackColor,
      foregroundColor: AppColors.whiteColor,
    ),
    // tabBarTheme: TabBarThemeData(
    //   unselectedLabelStyle: AppStyles.medium14White,
    //   labelStyle: AppStyles.bold16White,
    //   indicatorColor: AppColors.whiteColor,
    // ),
    textTheme: TextTheme(
      headlineLarge: AppStyles.medium20White,
      headlineMedium: AppStyles.bold24Black,
      labelLarge: AppStyles.medium24White,
      titleLarge: AppStyles.bold16White,
      titleMedium: AppStyles.medium14White,
      bodySmall: AppStyles.medium14Black,
    ),
  );
}
