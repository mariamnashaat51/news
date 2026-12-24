import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news/api/api_manager.dart';
import 'package:news/core/utils/app_colors.dart';
import 'package:news/core/utils/app_styles.dart';
import 'package:news/core/utils/app_utils.dart';
import 'package:news/l10n/app_localizations.dart';
import 'package:news/models/news/news.dart';
import 'package:news/models/source/source.dart';
import 'package:news/providers/app_language_provider.dart';
import 'package:news/ui/home/category_details/news/news_item.dart';
import 'package:news/ui/home/category_details/news/web_view_screen.dart';
import 'package:news/ui/home/widget/main_error_widget.dart';
import 'package:news/ui/home/widget/main_loading_widget.dart';
import 'package:provider/provider.dart';

class NewsWidget extends StatefulWidget {
  final Source source;

  const NewsWidget({super.key, required this.source});

  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget>
    with AutomaticKeepAliveClientMixin {
  final ScrollController _scrollController = ScrollController();

  List<News> newsList = [];

  int currentPage = 1;
  final int pageSize = 20;

  bool isLoading = false;
  bool hasMore = true;
  String? errorMessage;

  String? currentLanguage;

  late Future<List<News>> newsFuture;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  // Get selected language and reload news when it changes
  @override
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final language = context.watch<AppLanguageProvider>().appLanguage;

    if (currentLanguage != language) {
      currentLanguage = language;
      resetNews();
    }
  }

  // Reset news
  void resetNews() {
    newsList = [];
    currentPage = 1;
    hasMore = true;
    isLoading = false;
    errorMessage = null;

    newsFuture = getNews();
  }

  @override
  void didUpdateWidget(covariant NewsWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.source.id != widget.source.id) {
      resetNews();
    }
  }

  void _onScroll() {
    if (_scrollController.hasClients &&
        _scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 200) {
      if (!isLoading && hasMore) {
        loadMoreNews();
      }
    }
  }

  // Get news
  Future<List<News>> getNews() async {
    print('Language: $currentLanguage');
    print('Source ID: ${widget.source.id}');

    final response = await ApiManager.getNewsBySourceId(
      sourceId: widget.source.id ?? '',
      language: currentLanguage ?? 'en',
      page: currentPage,
      pageSize: pageSize,
    );

    newsList = response.articles ?? [];

    currentPage++;

    if (newsList.length < pageSize) {
      hasMore = false;
    }

    return newsList;
  }

  // Load more news
  Future<void> loadMoreNews() async {
    if (isLoading || !hasMore) return;

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final response = await ApiManager.getNewsBySourceId(
        sourceId: widget.source.id ?? '',
        language: currentLanguage ?? 'en',
        page: currentPage,
        pageSize: pageSize,
      );

      if (!mounted) return;

      final newArticles = response.articles ?? [];

      setState(() {
        newsList.addAll(newArticles);
        currentPage++;

        if (newArticles.length < pageSize) {
          hasMore = false;
        }

        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
        errorMessage = e.toString();
      });
    }
  }

  // Retry loading
  Future<void> retryLoading() async {
    setState(() {
      resetNews();
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    double width = context.width;
    double height = context.height;

    return FutureBuilder<List<News>>(
      future: newsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return MainLoadingWidget();
        }

        if (snapshot.hasError) {
          return MainErrorWidget(
            errorMessage: snapshot.error.toString(),
            onTryAgain: retryLoading,
          );
        }

        return newsList.isEmpty
            ? Center(
                child: Text(
                  AppLocalizations.of(context)!.no_news_found,
                  style: AppStyles.bold20Red,
                ),
              )
            : ListView.builder(
                controller: _scrollController,
                itemBuilder: (context, index) {
                  if (index == newsList.length) {
                    if (errorMessage != null) {
                      return Center(
                        child: TextButton(
                          onPressed: hasMore ? loadMoreNews : null,
                          child: Text(
                            AppLocalizations.of(context)!
                                .retry_loading_more_news,
                            style: AppStyles.bold20Red,
                          ),
                        ),
                      );
                    }

                    if (!hasMore) {
                      return Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: height * 0.02,
                          ),
                          child: Text(
                            AppLocalizations.of(context)!.no_more_news,
                            style: AppStyles.bold20Red,
                          ),
                        ),
                      );
                    }

                    if (isLoading) {
                      return Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: width * 0.02,
                          vertical: height * 0.02,
                        ),
                        child: Center(child: MainLoadingWidget()),
                      );
                    }

                    return SizedBox(height: height * 0.02);
                  }

                  return GestureDetector(
                    onTap: () {
                      showMyBottomSheet(newsList[index]);
                    },
                    child: NewsItem(news: newsList[index]),
                  );
                },
                itemCount: newsList.length + 1,
              );
      },
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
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
                  final url = news.url;

                  if (url == null || url.isEmpty) return;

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

/*
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news/api/api_manager.dart';
import 'package:news/core/utils/app_colors.dart';
import 'package:news/core/utils/app_styles.dart';
import 'package:news/core/utils/app_utils.dart';
import 'package:news/models/news/news.dart';
import 'package:news/models/source/source.dart';
import 'package:news/ui/home/category_details/news/news_item.dart';
import 'package:news/ui/home/category_details/news/web_view_screen.dart';
import 'package:news/ui/home/widget/main_error_widget.dart';
import 'package:news/ui/home/widget/main_loading_widget.dart';

class NewsWidget extends StatefulWidget {
  final Source source;
  const NewsWidget({super.key, required this.source});

  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: ApiManager.getNewsBySourceId(sourceId: widget.source.id ?? ''),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return MainLoadingWidget();
        } else if (snapshot.hasError) {
          return MainErrorWidget(
            errorMessage: snapshot.error.toString(),
            onTryAgain: () {
              ApiManager.getNewsBySourceId(sourceId: widget.source.id ?? '');
            },
          );
        } else {
          var newsList = snapshot.data?.articles ?? [];
          return newsList.isEmpty
              ? Center(
                  child: Text('⚠️ No News Found', style: AppStyles.bold20Red),
                )
              : ListView.builder(
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        // TODO: Bottom sheet
                        showMyBottomSheet(newsList[index]);
                      },

                      child: NewsItem(news: newsList[index]),
                    );
                  },
                  itemCount: newsList.length,
                );
        }
      },
    );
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
                  'View Full Article',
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
*/
