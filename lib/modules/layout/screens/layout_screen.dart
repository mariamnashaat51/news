import 'package:flutter/material.dart';
import 'package:news/core/utils/app_colors.dart';
import 'package:news/core/utils/app_styles.dart';
import 'package:news/core/utils/app_utils.dart';
import 'package:news/models/app_category.dart';
import 'package:news/modules/layout/screens/article_screen.dart';
import 'package:news/modules/layout/screens/home_screen.dart';
import 'package:news/modules/layout/widgets/theme_widget.dart';

class LayoutScreen extends StatefulWidget {
  const LayoutScreen({super.key});

  @override
  State<LayoutScreen> createState() => _LayoutScreenState();
}

class _LayoutScreenState extends State<LayoutScreen> {
  AppCategory? selectedCategory;

  @override
  Widget build(BuildContext context) {
    double width = context.width;
    double height = context.height;
    // AppThemeProvider appThemeProvider = Provider.of<AppThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: AppColors.transparentColor,
        title: Text(
          selectedCategory?.name ?? 'Home',
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              //  TODO: search
            },
            icon: Icon(Icons.search, size: 30),
          ),
        ],
      ),

      drawer: Drawer(
        backgroundColor: AppColors.blackColor,
        width: width * 0.7,
        clipBehavior: Clip.none,
        child: Column(
          spacing: height * 0.02,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: AppColors.whiteColor),
              child: Center(
                child: Text('News App', style: AppStyles.bold24Black),
              ),
            ),

            /// Home
            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.04),
              child: InkWell(
                onTap: () {
                  selectedCategory = null;
                  setState(() {});
                  Navigator.of(context).pop();
                },
                child: Row(
                  spacing: width * 0.02,
                  children: [
                    Icon(
                      Icons.home_outlined,
                      color: AppColors.whiteColor,
                      size: 30,
                    ),
                    Text('Go To Home', style: AppStyles.bold20White),
                  ],
                ),
              ),
            ),
            Divider(
              color: AppColors.whiteColor,
              thickness: 1,
              indent: width * 0.04,
              endIndent: width * 0.042,
            ),

            /// Theme
            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.04),
              child: Column(
                spacing: height * 0.02,
                children: [
                  Row(
                    spacing: width * 0.02,
                    children: [
                      Icon(
                        Icons.format_paint_outlined,
                        color: AppColors.whiteColor,
                        size: 30,
                      ),
                      Text('Theme', style: AppStyles.bold20White),
                    ],
                  ),
                  ThemeWidget(),
                ],
              ),
            ),
            Divider(
              color: AppColors.whiteColor,
              thickness: 1,
              indent: width * 0.04,
              endIndent: width * 0.042,
            ),

            /// Language
            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.04),
              child: Column(
                children: [
                  Row(
                    spacing: width * 0.02,
                    children: [
                      Icon(
                        Icons.language,
                        color: AppColors.whiteColor,
                        size: 30,
                      ),
                      Text('Language', style: AppStyles.bold20White),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.04,
          vertical: height * 0.022,
        ),
        child: selectedCategory == null
            ? HomeScreen(onTap: choosedCategory)
            : ArticleScreen(),
      ),
    );
  }

  void choosedCategory(AppCategory category) {
    selectedCategory = category;
    setState(() {});
  }
}
