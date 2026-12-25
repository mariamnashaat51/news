import 'package:flutter/material.dart';
import 'package:news/core/utils/app_colors.dart';
import 'package:news/core/utils/app_styles.dart';
import 'package:news/core/utils/app_utils.dart';
import 'package:news/l10n/app_localizations.dart';
import 'package:news/providers/app_language_provider.dart';
import 'package:provider/provider.dart';

class LanguageConfigItem extends StatelessWidget {
  const LanguageConfigItem({super.key});

  @override
  Widget build(BuildContext context) {
    double width = context.width;

    AppLanguageProvider appLanguageProvider = Provider.of<AppLanguageProvider>(
      context,
    );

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
          child: DropdownButton<String>(
            value: appLanguageProvider.appLanguage,
            isExpanded: true,
            dropdownColor: AppColors.blackColor,
            borderRadius: BorderRadius.circular(16),
            menuMaxHeight: 150,
            itemHeight: 60,
            style: AppStyles.medium20White,
            icon: Icon(
              Icons.arrow_drop_down,
              size: 30,
              color: AppColors.whiteColor,
            ),
            items: [
              DropdownMenuItem(
                value: 'en',
                child: Text(
                  AppLocalizations.of(context)!.english,
                  style: AppStyles.medium20White,
                ),
              ),
              DropdownMenuItem(
                value: 'ar',
                child: Text(
                  AppLocalizations.of(context)!.arabic,
                  style: AppStyles.medium20White,
                ),
              ),
            ],
            onChanged: (value) {
              if (value != null) {
                appLanguageProvider.changeLanguage(value);
                Navigator.of(context).pop();
              }
            },
          ),
        ),
      ),
    );
  }
}
