import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news/core/utils/app_colors.dart';
import 'package:news/core/utils/app_styles.dart';
import 'package:news/core/utils/app_utils.dart';
import 'package:news/l10n/app_localizations.dart';
import 'package:news/models/news/news.dart';
import 'package:news/ui/home/widget/main_loading_widget.dart';
import 'package:timeago/timeago.dart' as timeago;

class NewsItem extends StatelessWidget {
  final News news;

  const NewsItem({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    double width = context.width;
    double height = context.height;
    var theme = Theme.of(context);
    var textTheme = Theme.of(context).textTheme;
    return Container(
      margin: EdgeInsets.only(
        left: width * 0.02,
        right: width * 0.02,
        top: height * 0.02,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.02,
        vertical: height * 0.012,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: theme.dividerColor),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: height * 0.02,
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
          Text(news.title ?? '', style: textTheme.titleLarge),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            verticalDirection: VerticalDirection.up,
            spacing: width * 0.02,
            children: [
              Expanded(
                child: Text(
                  '${AppLocalizations.of(context)!.by} ${news.author ?? AppLocalizations.of(context)!.unknown}',
                  style: AppStyles.medium12Gray,
                  maxLines: 3,
                ),
              ),
              Text(getTimeAgo(news.publishedAt), style: AppStyles.medium12Gray),
            ],
          ),
        ],
      ),
    );
  }

  String getTimeAgo(String? publishedAt) {
    if (publishedAt == null) return '';

    final date = DateTime.tryParse(publishedAt);

    if (date == null) return '';

    return timeago.format(date.toLocal());
  }
}
