import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news/api/api_manager.dart';
import 'package:news/core/utils/app_colors.dart';
import 'package:news/core/utils/app_utils.dart';
import 'package:news/l10n/app_localizations.dart';
import 'package:news/models/category/app_category.dart';
import 'package:news/models/news/news.dart';
import 'package:news/models/news/news_response.dart';
import 'package:news/ui/home/category_details/category_details.dart';
import 'package:news/ui/home/category_details/news/web_view_screen.dart';
import 'package:news/ui/home/category_fragment/screens/category_fragment.dart';
import 'package:news/ui/home/drawer/home_drawer.dart';
import 'package:news/ui/home/widget/main_error_widget.dart';
import 'package:news/ui/home/widget/main_loading_widget.dart';

import 'home/category_details/news/news_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  AppCategory? selectedCategory;
  String? selectedSourceId;
  bool isSearching = false;
  String searchQuery = '';

  Future<NewsResponse>? searchFuture;

  final TextEditingController searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double width = context.width;
    double height = context.height;
    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: AppColors.transparentColor,

        title: isSearching
            ? TextField(
                controller: searchController,
                autofocus: true,
                cursorColor: Theme.of(context).dividerColor,

                decoration: InputDecoration(
                  hintText: AppLocalizations.of(context)!.search,
                  hintStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Theme.of(context).dividerColor,
                    fontSize: 20,
                  ),

                  prefixIcon: Icon(
                    Icons.search_rounded,
                    color: Theme.of(context).dividerColor,
                  ),

                  suffixIcon: IconButton(
                    tooltip: 'Close search',
                    onPressed: () {
                      setState(() {
                        isSearching = false;
                        searchQuery = '';
                        searchFuture = null;
                        searchController.clear();
                      });
                    },
                    icon: const Icon(Icons.close_rounded),
                    color: Theme.of(context).dividerColor,
                  ),

                  filled: true,
                  fillColor: Theme.of(context).scaffoldBackgroundColor,

                  contentPadding: EdgeInsets.symmetric(
                    horizontal: width * 0.012,
                    vertical: height * 0.012,
                  ),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(
                      color: Theme.of(context).dividerColor
                          .withValues(alpha: 0.5),
                      width: 1,
                    ),
                  ),

                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(
                      color: Theme.of(context).dividerColor,
                      width: 1.5,
                    ),
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    searchQuery = value.trim();

                    if (searchQuery.isNotEmpty) {
                      searchFuture = ApiManager.getNewsBySourceId(
                        query: searchQuery,
                        sourceId: selectedSourceId ?? '',
                        language: Localizations.localeOf(context).languageCode,
                      );
                    } else {
                      searchFuture = null;
                    }
                  });
                },
              )
            : Text(
                selectedCategory != null
                    ? AppCategory.getCategoryName(
                        AppLocalizations.of(context)!,
                        selectedCategory!.id,
                      )
                    : AppLocalizations.of(context)!.home,
                style: Theme.of(context).textTheme.headlineLarge,
              ),

        centerTitle: true,

        actions: [
          if (!isSearching)
            IconButton(
              onPressed: () {
                setState(() {
                  isSearching = true;
                });
              },
              icon: const Icon(Icons.search, size: 30),
            ),
        ],
      ),

      drawer: isSearching ? null : HomeDrawer(onGoToHomeClick: onGoToHomeClick),

      body: searchQuery.isNotEmpty
          ? buildSearchResults()
          : selectedCategory == null
          ? CategoryFragment(onCategoryClick: onCategoryClick)
          : CategoryDetails(
              category: selectedCategory!,
              onSourceChanged: (String sourceId) {
                setState(() {
                  selectedSourceId = sourceId;
                });
              },
            ),
    );
  }

  Widget buildSearchResults() {
    return FutureBuilder<NewsResponse>(
      future: searchFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return MainLoadingWidget();
        }

        if (snapshot.hasError) {
          return MainErrorWidget(
            errorMessage: AppLocalizations.of(context)!.something_went_wrong,
            onTryAgain: () {
              setState(() {
                searchFuture = ApiManager.getNewsBySourceId(
                  query: searchQuery,
                  sourceId: selectedSourceId ?? '',
                  language: Localizations.localeOf(context).languageCode,
                );
              });
            },
          );
        }

        final newsList = snapshot.data?.articles ?? [];

        if (newsList.isEmpty) {
          return Center(
            child: Text(AppLocalizations.of(context)!.no_news_found),
          );
        }

        return ListView.builder(
          itemCount: newsList.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                showMyBottomSheet(newsList[index]);
              },
              child: NewsItem(news: newsList[index]),
            );
          },
        );
      },
    );
  }

  void onCategoryClick(AppCategory category) {
    setState(() {
      selectedCategory = category;
    });
  }

  void onGoToHomeClick() {
    setState(() {
      selectedCategory = null;
    });

    Navigator.of(context).pop();
  }

  void showMyBottomSheet(News news) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          margin: EdgeInsets.symmetric(
            horizontal: context.width * 0.02,
            vertical: context.height * 0.02,
          ),
          padding: EdgeInsets.all(context.width * 0.04),
          decoration: BoxDecoration(
            color: Theme.of(context).dividerColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: context.height * 0.02,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CachedNetworkImage(
                  imageUrl: news.urlToImage ?? '',
                  placeholder: (context, url) => MainLoadingWidget(),
                  errorWidget: (context, url, error) => Center(
                    child: Icon(
                      Icons.image_not_supported_outlined,
                      color: AppColors.redColor,
                      size: 30,
                    ),
                  ),
                ),
              ),
              Text(
                news.content ?? '',
                style: Theme.of(context).textTheme.bodySmall,
              ),

              ElevatedButton(
                onPressed: () {
                  // TODO: Open web view
                  final url = news.url;

                  if (url == null || url.isEmpty) {
                    return;
                  }

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => WebViewScreen(url: url),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                  foregroundColor: Theme.of(context).dividerColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: context.width * 0.02,
                    vertical: context.height * 0.02,
                  ),
                ),
                child: Text(
                  AppLocalizations.of(context)!.view_full_article,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
