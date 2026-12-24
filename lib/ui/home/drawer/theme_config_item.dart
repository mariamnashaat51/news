import 'package:flutter/material.dart';
import 'package:news/core/utils/app_colors.dart';
import 'package:news/core/utils/app_styles.dart';
import 'package:news/core/utils/app_utils.dart';
import 'package:news/l10n/app_localizations.dart';
import 'package:news/providers/app_theme_provider.dart';
import 'package:provider/provider.dart';

class ThemeConfigItem extends StatelessWidget {
  const ThemeConfigItem({super.key});

  @override
  Widget build(BuildContext context) {
    double width = context.width;
    AppThemeProvider appThemeProvider = Provider.of<AppThemeProvider>(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.04),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: width * 0.02),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.whiteColor, width: 2),
          borderRadius: BorderRadius.circular(16),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<ThemeMode>(
            value: appThemeProvider.appTheme,
            isExpanded: true,

            // Menu Style
            dropdownColor: AppColors.blackColor,
            borderRadius: BorderRadius.circular(16),
            menuMaxHeight: 150,
            itemHeight: 60,

            // Selected Item Style
            style: AppStyles.medium20White,

            icon: Icon(
              Icons.arrow_drop_down,
              size: 30,
              color: AppColors.whiteColor,
            ),

            items: [
              DropdownMenuItem(
                value: ThemeMode.light,
                child: Text(
                  AppLocalizations.of(context)!.light,
                  style: AppStyles.medium20White,
                ),
              ),
              DropdownMenuItem(
                value: ThemeMode.dark,
                child: Text(
                  AppLocalizations.of(context)!.dark,
                  style: AppStyles.medium20White,
                ),
              ),
            ],

            onChanged: (value) {
              if (value != null) {
                appThemeProvider.changeTheme(value);
              }
              Navigator.of(context).pop();
            },
          ),
        ),
      ),
    );
  }
}
