import 'package:news/core/utils/app_assets.dart';
import 'package:news/l10n/app_localizations.dart';

class AppCategory {
  String id;
  String name;
  String image;

  AppCategory({required this.id, required this.name, required this.image});

  static List<AppCategory> getCategoryList() {
    return [
      AppCategory(
        id: 'general',
        name: 'General',
        image: AppAssets.generalImage,
      ),
      AppCategory(
        id: 'business',
        name: 'Business',
        image: AppAssets.businessImage,
      ),
      AppCategory(id: 'sports', name: 'Sports', image: AppAssets.sportImage),
      AppCategory(
        id: 'technology',
        name: 'Technology',
        image: AppAssets.technologyImage,
      ),
      AppCategory(
        id: 'entertainment',
        name: 'Entertainment',
        image: AppAssets.entertainmentImage,
      ),
      AppCategory(id: 'health', name: 'Health', image: AppAssets.healthImage),
      AppCategory(
        id: 'science',
        name: 'Science',
        image: AppAssets.scienceImage,
      ),
    ];
  }

  static String getCategoryName(AppLocalizations localization, String id) {
    switch (id) {
      case 'general':
        return localization.general;
      case 'business':
        return localization.business;
      case 'sports':
        return localization.sports;
      case 'technology':
        return localization.technology;
      case 'entertainment':
        return localization.entertainment;
      case 'health':
        return localization.health;
      case 'science':
        return localization.science;
      default:
        return id;
    }
  }

}

List<AppCategory> categories = [
  AppCategory(id: 'general', name: 'General', image: AppAssets.generalImage),
  AppCategory(id: 'business', name: 'Business', image: AppAssets.businessImage),
  AppCategory(id: 'sports', name: 'Sports', image: AppAssets.sportImage),
  AppCategory(
    id: 'technology',
    name: 'Technology',
    image: AppAssets.technologyImage,
  ),
  AppCategory(
    id: 'entertainment',
    name: 'Entertainment',
    image: AppAssets.entertainmentImage,
  ),
  AppCategory(id: 'health', name: 'Health', image: AppAssets.healthImage),
  AppCategory(id: 'science', name: 'Science', image: AppAssets.scienceImage),
];
