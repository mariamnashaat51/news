import 'package:flutter/material.dart';
import 'package:news/core/utils/app_colors.dart';
import 'package:news/core/utils/app_utils.dart';
import 'package:news/l10n/app_localizations.dart';
import 'package:news/models/category/app_category.dart';
import 'package:news/providers/app_theme_provider.dart';
import 'package:provider/provider.dart';

class CategoryItem extends StatelessWidget {
  final AppCategory category;
  final bool isLeft;

  const CategoryItem({super.key, required this.category, required this.isLeft});

  @override
  Widget build(BuildContext context) {
    double width = context.width;
    double height = context.height;

    AppThemeProvider appThemeProvider = Provider.of<AppThemeProvider>(context);

    final localization = AppLocalizations.of(context)!;

    return Container(
      decoration: BoxDecoration(
        color: appThemeProvider.isDark
            ? AppColors.whiteColor
            : AppColors.blackColor,
        borderRadius: BorderRadius.circular(24),
      ),
      clipBehavior: Clip.antiAlias,
      height: height * 0.24,
      child: Row(
        textDirection: isLeft ? TextDirection.ltr : TextDirection.rtl,
        spacing: width * 0.02,
        children: [
          Expanded(
            child: Image.asset(
              category.image,
              fit: BoxFit.fill,
              height: double.infinity,
              width: double.infinity,
            ),
          ),

          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.02),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    AppCategory.getCategoryName(localization, category.id),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.headlineMedium!
                        .copyWith(fontSize: 22.6),
                  ),

                  Container(
                    decoration: BoxDecoration(
                      color: appThemeProvider.isDark
                          ? AppColors.grayDarkColor
                          : AppColors.grayLightColor,
                      borderRadius: BorderRadius.circular(360),
                    ),
                    child: Row(
                      textDirection: isLeft
                          ? TextDirection.ltr
                          : TextDirection.rtl,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: width * 0.022,
                            vertical: height * 0.012,
                          ),
                          child: Text(
                            localization.view_all,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.labelLarge!
                                .copyWith(fontSize: 22),
                          ),
                        ),

                        CircleAvatar(
                          radius: 25,
                          backgroundColor: appThemeProvider.isDark
                              ? AppColors.blackColor
                              : AppColors.whiteColor,
                          foregroundColor: appThemeProvider.isDark
                              ? AppColors.whiteColor
                              : AppColors.blackColor,
                          child: Icon(
                            isLeft
                                ? Icons.arrow_forward_ios_rounded
                                : Icons.arrow_back_ios_rounded,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
