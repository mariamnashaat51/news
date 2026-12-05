import 'package:news/core/utils/app_assets.dart';

class AppCategory {
  String id;
  String name;
  String image;

  AppCategory({required this.id, required this.name, required this.image});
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
