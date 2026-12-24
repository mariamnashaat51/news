import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news/api/api_manager.dart';
import 'package:news/core/utils/app_colors.dart';
import 'package:news/core/utils/app_styles.dart';
import 'package:news/core/utils/app_utils.dart';
import 'package:news/l10n/app_localizations.dart';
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

class _NewsWidgetState extends State<NewsWidget>
    with AutomaticKeepAliveClientMixin {
  final ScrollController _scrollController = ScrollController();

  List<News> newsList = [];

  int currentPage = 1;
  final int pageSize = 20;

  bool isLoading = false;
  bool hasMore = true;
  String? errorMessage;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(_onScroll);

    getNews();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      if (!isLoading && hasMore) {
        getNews();
      }
    }
  }

  Future<void> getNews() async {
    if (isLoading || !hasMore) return;

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final response = await ApiManager.getNewsBySourceId(
        sourceId: widget.source.id ?? '',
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

  Future<void> retryLoading() async {
    errorMessage = null;
    await getNews();
  }

  @override
  Widget build(BuildContext context) {
    double width = context.width;
    double height = context.height;
    super.build(context);

    if (newsList.isEmpty && isLoading) {
      return MainLoadingWidget();
    }

    if (newsList.isEmpty && errorMessage != null) {
      return MainErrorWidget(
        errorMessage: errorMessage!,
        onTryAgain: retryLoading,
      );
    }

    if (newsList.isEmpty) {
      return Center(
        child: Text(
          AppLocalizations.of(context)!.no_news_found,
          style: AppStyles.bold20Red,
        ),
      );
    }

    return ListView.builder(
      controller: _scrollController,
      itemCount: newsList.length + 1,

      itemBuilder: (context, index) {
        if (index == newsList.length) {
          if (errorMessage != null) {
            return Center(
              child: TextButton(
                onPressed: hasMore ? retryLoading : null,
                child: Text(
                  hasMore
                      ? AppLocalizations.of(context)!.retry_loading_more_news
                      : AppLocalizations.of(context)!.no_more_news,
                  style: AppStyles.bold20Red,
                ),
              ),
            );
          }

          if (!hasMore) {
            return Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: height * 0.02),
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
