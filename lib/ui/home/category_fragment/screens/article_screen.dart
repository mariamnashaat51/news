import 'package:flutter/material.dart';
import 'package:news/core/utils/app_colors.dart';
import 'package:news/models/source/source.dart';
import 'package:news/ui/home/category_details/news/news_widget.dart';

class ArticleScreen extends StatelessWidget {
  final List<Source> sources;

  const ArticleScreen({super.key, required this.sources});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: sources.length,
      child: Column(
        children: [
          TabBar(
            dividerColor: AppColors.transparentColor,
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: sources.map((source) {
              return Tab(text: source.name ?? '');
            }).toList(),
          ),
          Expanded(
            child: TabBarView(
              children: sources.map((source) {
                return NewsWidget(source: source);
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
