import 'package:flutter/material.dart';
import 'package:news/core/utils/app_assets.dart';
import 'package:news/core/utils/app_styles.dart';
import 'package:news/core/utils/app_utils.dart';

class ArticleWidget extends StatelessWidget {
  const ArticleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    double width = context.width;
    double height = context.height;
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: width * 0.02,
        vertical: height * 0.01,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.02,
        vertical: height * 0.01,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(context).dividerColor),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        spacing: height * 0.02,
        children: [
          Image.asset(AppAssets.newsImage),
          Text(
            '40-year-old man falls 200 feet to his death while canyoneering at national park',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('By : Jon Haworth', style: AppStyles.medium12Gray),
              Text('15 minutes ago', style: AppStyles.medium12Gray),
            ],
          ),
        ],
      ),
    );
  }
}
