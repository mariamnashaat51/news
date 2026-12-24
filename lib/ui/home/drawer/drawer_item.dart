import 'package:flutter/material.dart';
import 'package:news/core/utils/app_colors.dart';
import 'package:news/core/utils/app_styles.dart';
import 'package:news/core/utils/app_utils.dart';

class DrawerItem extends StatelessWidget {
  final IconData iconName;
  final String text;
  const DrawerItem({super.key, required this.iconName, required this.text});

  @override
  Widget build(BuildContext context) {
    double width = context.width;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.04),
      child: Row(
        spacing: width * 0.02,
        children: [
          Icon(iconName, color: AppColors.whiteColor, size: 30),
          Text(text, style: AppStyles.bold20White),
        ],
      ),
    );
  }
}
