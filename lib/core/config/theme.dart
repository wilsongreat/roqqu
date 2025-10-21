import 'package:flutter/material.dart';
import 'package:roqqu/core/resources/app_colors.dart';


abstract class AppTheme {
  static ThemeData get dark {
    return ThemeData(
      appBarTheme: const AppBarTheme(
        elevation: 0,
        color: AppColors.bgColor,
      ),
      scaffoldBackgroundColor: AppColors.bgColor,
      // primaryColor: AppColors.primaryColor,
      splashColor: Colors.transparent,
      // colorScheme: ColorScheme.fromSeed(seedColor: AppColors.secondaryColor),
      useMaterial3: true,
    );
  }
}
