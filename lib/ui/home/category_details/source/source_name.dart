import 'package:flutter/material.dart';
import 'package:news/models/source/source.dart';

class SourceName extends StatelessWidget {
  final Source source;
  final bool isSelected;
  const SourceName({super.key, required this.source, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Text(
      source.name ?? '',
      style: isSelected
          ? Theme.of(context).textTheme.titleLarge
          : Theme.of(context).textTheme.titleMedium,
    );
  }
}
