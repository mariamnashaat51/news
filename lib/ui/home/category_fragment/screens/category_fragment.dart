import 'package:flutter/material.dart';
import 'package:news/core/utils/app_utils.dart';
import 'package:news/l10n/app_localizations.dart';
import 'package:news/models/category/app_category.dart';
import 'package:news/ui/home/category_fragment/category_item.dart';

typedef OnCategory = void Function(AppCategory);

class CategoryFragment extends StatelessWidget {
  final OnCategory onCategoryClick;
  const CategoryFragment({super.key, required this.onCategoryClick});

  @override
  Widget build(BuildContext context) {
    double height = context.height;
    double width = context.width;
    var categoryList = AppCategory.getCategoryList();
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.04),
      child: SingleChildScrollView(
        child: Column(
          spacing: height * 0.02,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.of(context)!.good_morning,
              style: Theme.of(context).textTheme.labelLarge,
            ),
            ListView.separated(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    // TODO: click
                    onCategoryClick(categoryList[index]);
                  },
                  child: CategoryItem(
                    category: categories[index],
                    isLeft: index % 2 == 0,
                  ),
                );
              },
              separatorBuilder: (context, index) =>
                  SizedBox(height: height * 0.02),
              itemCount: categories.length,
            ),
          ],
        ),
      ),
    );
  }
}
