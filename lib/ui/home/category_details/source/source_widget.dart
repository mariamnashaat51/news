import 'package:flutter/material.dart';
import 'package:news/core/utils/app_colors.dart';
import 'package:news/models/source/source.dart';
import 'package:news/ui/home/category_details/news/news_widget.dart';
import 'package:news/ui/home/category_details/source/source_name.dart';

class SourceWidget extends StatefulWidget {
  final List<Source> sourcesList;
  final Function(String) onSourceChanged;

  const SourceWidget({
    super.key,
    required this.sourcesList,
    required this.onSourceChanged,
  });

  @override
  State<SourceWidget> createState() => _SourceWidgetState();
}

class _SourceWidgetState extends State<SourceWidget> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: widget.sourcesList.length,
      child: Builder(
        builder: (context) {
          final tabController = DefaultTabController.of(context);

          return Column(
            children: [
              TabBar(
                controller: tabController,
                isScrollable: true,
                dividerColor: AppColors.transparentColor,
                indicatorColor: Theme.of(context).splashColor,
                tabAlignment: TabAlignment.start,
                onTap: (index) {
                  widget.onSourceChanged(widget.sourcesList[index].id ?? '');
                },
                tabs: widget.sourcesList.map((source) {
                  return SourceName(source: source, isSelected: false);
                }).toList(),
              ),
              Expanded(
                child: TabBarView(
                  controller: tabController,
                  children: widget.sourcesList.map((source) {
                    return NewsWidget(key: ValueKey(source.id), source: source);
                  }).toList(),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/*
import 'package:flutter/material.dart';
import 'package:news/core/utils/app_colors.dart';
import 'package:news/models/source/source.dart';
import 'package:news/ui/home/category_details/news/news_widget.dart';
import 'package:news/ui/home/category_details/source/source_name.dart';



class SourceWidget extends StatefulWidget {
  final List<Source> sourcesList;
  const SourceWidget({super.key, required this.sourcesList});

  @override
  State<SourceWidget> createState() => _SourceWidgetState();
}

class _SourceWidgetState extends State<SourceWidget> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: widget.sourcesList.length,
      child: Column(
        children: [
          TabBar(
            isScrollable: true,
            onTap: (index) {
              selectedIndex = index;
              setState(() {});
            },
            dividerColor: AppColors.transparentColor,
            indicatorColor: Theme.of(context).splashColor,
            tabAlignment: TabAlignment.start,
            tabs: widget.sourcesList.map((source) {
              return SourceName(
                source: source,
                isSelected: selectedIndex == widget.sourcesList.indexOf(source),
              );
            }).toList(),
          ),
          Expanded(
            child: NewsWidget(source: widget.sourcesList[selectedIndex]),
          ),
        ],
      ),
    );
  }
}
*/
