import 'package:flutter/material.dart';
import 'package:news/core/utils/app_styles.dart';

class MainErrorWidget extends StatelessWidget {
  final String errorMessage;
  final VoidCallback onTryAgain;
  const MainErrorWidget({
    super.key,
    required this.errorMessage,
    required this.onTryAgain,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(errorMessage, style: AppStyles.bold20Red),
        ElevatedButton(
          onPressed: onTryAgain,
          child: Text('Try Again', style: AppStyles.bold16Black),
        ),
      ],
    );
  }
}
