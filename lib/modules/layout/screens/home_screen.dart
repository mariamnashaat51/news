import 'package:flutter/material.dart';
import 'package:news/core/utils/app_utils.dart';
import 'package:news/models/app_category.dart';
import 'package:news/modules/layout/widgets/category_widget.dart';

class HomeScreen extends StatelessWidget {
  final void Function(AppCategory category) onTap;

  const HomeScreen({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    double height = context.height;

    return Column(
      spacing: height * 0.022,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Good Morning\nHere is Some News For You',
          style: Theme.of(context).textTheme.labelLarge,
        ),
        Expanded(
          child: ListView.separated(
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  onTap(categories[index]);
                },
                child: CategoryWidget(
                  category: categories[index],
                  isLeft: index % 2 == 0,
                ),
              );
            },
            separatorBuilder: (context, index) =>
                SizedBox(height: height * 0.02),
            itemCount: categories.length,
          ),
        ),
      ],
    );
  }
}
