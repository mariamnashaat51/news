import 'package:flutter/material.dart';
import 'package:news/core/utils/app_colors.dart';
import 'package:news/modules/layout/widgets/article_widget.dart';

class ArticleScreen extends StatelessWidget {
  const ArticleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DefaultTabController(
          length: 10,
          child: TabBar(
            dividerColor: AppColors.transparentColor,
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: [
              Tab(text: 'ABC News'),
              Tab(text: 'Aftenposten'),
              Tab(text: 'ANSA.it'),
              Tab(text: 'Ary News'),
              Tab(text: 'Axios'),
              Tab(text: 'ABC News'),
              Tab(text: 'Aftenposten'),
              Tab(text: 'ANSA.it'),
              Tab(text: 'Ary News'),
              Tab(text: 'Axios'),
            ],
          ),
        ),
        Expanded(
          child: ListView.separated(
            itemBuilder: (context, index) {
              return ArticleWidget();
            },
            separatorBuilder: (context, index) => SizedBox(),
            itemCount: 10,
          ),
        ),
      ],
    );
  }
}
