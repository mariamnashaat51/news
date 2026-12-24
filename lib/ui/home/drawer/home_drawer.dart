import 'package:flutter/material.dart';
import 'package:news/core/utils/app_colors.dart';
import 'package:news/core/utils/app_styles.dart';
import 'package:news/core/utils/app_utils.dart';
import 'package:news/l10n/app_localizations.dart';
import 'package:news/ui/home/drawer/divider_item.dart';
import 'package:news/ui/home/drawer/drawer_item.dart';
import 'package:news/ui/home/drawer/language_config_item.dart';
import 'package:news/ui/home/drawer/theme_config_item.dart';

class HomeDrawer extends StatelessWidget {
  final VoidCallback onGoToHomeClick;
  const HomeDrawer({super.key, required this.onGoToHomeClick});

  @override
  Widget build(BuildContext context) {
    double width = context.width;
    double height = context.height;
    return Drawer(
      backgroundColor: AppColors.blackColor,
      width: width * 0.7,
      clipBehavior: Clip.none,
      child: Column(
        spacing: height * 0.02,
        children: [
          /// Drawer Header
          DrawerHeader(
            decoration: BoxDecoration(color: AppColors.whiteColor),
            child: Center(
              child: Text(
                AppLocalizations.of(context)!.news_app,
                style: AppStyles.bold24Black,
              ),
            ),
          ),

          /// Home
          InkWell(
            onTap: () {
              // TODO: GO To Home
              onGoToHomeClick();
            },
            child: DrawerItem(
              iconName: Icons.home_outlined,
              text: AppLocalizations.of(context)!.go_to_home,
            ),
          ),

          DividerItem(),

          /// Theme
          DrawerItem(
            iconName: Icons.format_paint_outlined,
            text: AppLocalizations.of(context)!.theme,
          ),
          ThemeConfigItem(),

          DividerItem(),

          /// Language
          DrawerItem(
            iconName: Icons.language,
            text: AppLocalizations.of(context)!.language,
          ),
          LanguageConfigItem(),
        ],
      ),
    );
  }
}
