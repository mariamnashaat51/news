import 'package:flutter/material.dart';
import 'package:news/api/dio/dio_manager.dart';
import 'package:news/l10n/app_localizations.dart';
import 'package:news/models/category/app_category.dart';
import 'package:news/providers/app_language_provider.dart';
import 'package:news/ui/home/category_details/source/source_widget.dart';
import 'package:news/ui/home/widget/main_error_widget.dart';
import 'package:news/ui/home/widget/main_loading_widget.dart';
import 'package:provider/provider.dart';

class CategoryDetails extends StatefulWidget {
  final AppCategory category;
  final Function(String) onSourceChanged;

  const CategoryDetails({
    super.key,
    required this.category,
    required this.onSourceChanged,
  });

  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  late Future<dynamic> sourcesFuture;
  String? currentLanguage;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final language = Provider.of<AppLanguageProvider>(context).appLanguage;

    if (currentLanguage != language) {
      currentLanguage = language;
      sourcesFuture = getSources(language);
    }
  }

  Future<dynamic> getSources(String language) {
    return DioManager().getSources(
      categoryId: widget.category.id,
      language: language,
    );
  }

  @override
  void didUpdateWidget(covariant CategoryDetails oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.category.id != widget.category.id) {
      sourcesFuture = getSources(currentLanguage ?? 'en');
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: sourcesFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return MainLoadingWidget();
        }

        if (snapshot.hasError) {
          return MainErrorWidget(
            errorMessage: AppLocalizations.of(context)!.something_went_wrong,
            onTryAgain: () {
              setState(() {
                sourcesFuture = getSources(currentLanguage ?? 'en');
              });
            },
          );
        }

        if (snapshot.data?.status != 'ok') {
          return MainErrorWidget(
            errorMessage:
                snapshot.data?.message ??
                AppLocalizations.of(context)!.something_went_wrong,
            onTryAgain: () {
              setState(() {
                sourcesFuture = getSources(currentLanguage ?? 'en');
              });
            },
          );
        }

        final sourcesList = snapshot.data?.source ?? [];

        return SourceWidget(
          sourcesList: sourcesList,
          onSourceChanged: widget.onSourceChanged,
        );
      },
    );
  }
}
