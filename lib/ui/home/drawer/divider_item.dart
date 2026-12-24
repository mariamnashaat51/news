import 'package:flutter/material.dart';
import 'package:news/core/utils/app_colors.dart';
import 'package:news/core/utils/app_utils.dart';

class DividerItem extends StatelessWidget {
  const DividerItem({super.key});

  @override
  Widget build(BuildContext context) {
    double width = context.width;
    return Divider(
      color: AppColors.whiteColor,
      thickness: 1,
      indent: width * 0.04,
      endIndent: width * 0.042,
    );
  }
}
