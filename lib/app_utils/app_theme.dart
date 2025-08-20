import 'package:flutter/material.dart';
import 'package:session18/app_utils/app_colors.dart';
import 'package:session18/app_utils/app_styles.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.whiteColor,
    primaryColor: AppColors.whiteColor,
    canvasColor: AppColors.blackColor,
    textTheme: TextTheme(
      headlineMedium: AppStyles.medium20Black,
      headlineLarge: AppStyles.bold24Black,
      headlineSmall: AppStyles.bold20White,
      labelMedium: AppStyles.medium20Black,
      labelSmall: AppStyles.medium14White,
      titleLarge: AppStyles.bold16Black,
      titleMedium: AppStyles.medium14Black,
      bodyLarge: AppStyles.medium24Black,
    ),
    appBarTheme: AppBarTheme(
      color: AppColors.whiteColor,
      iconTheme: IconThemeData(color: AppColors.blackColor),
    ),
  );
  static final ThemeData darkTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.blackColor,
    primaryColor: AppColors.blackColor,
    canvasColor: AppColors.whiteColor,
    textTheme: TextTheme(
      headlineMedium: AppStyles.medium20White,
      headlineLarge: AppStyles.bold24Black,
      headlineSmall: AppStyles.bold20White,
      labelMedium: AppStyles.medium20White,
      labelSmall: AppStyles.medium14Black,
      titleLarge: AppStyles.bold16White,
      titleMedium: AppStyles.medium14White,
      bodyLarge: AppStyles.medium24White,
    ),
    appBarTheme: AppBarTheme(
      color: AppColors.blackColor,
      iconTheme: IconThemeData(color: AppColors.whiteColor),
    ),
  );
}
