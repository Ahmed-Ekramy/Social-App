import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:social_app/core/utils/app_color.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.lightBackgroundPrimary,
    primaryColor: AppColors.primaryColor,
    colorScheme: const ColorScheme.light(
      primary: AppColors.primaryColor,
      surface: AppColors.lightBackgroundSecondary,
      error: AppColors.errorColor,
    ),
    appBarTheme: AppBarTheme(
        titleSpacing: 20.0,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: AppColors.lightBackgroundPrimary,
          statusBarIconBrightness: Brightness.dark,
        ),
        backgroundColor: AppColors.lightBackgroundPrimary,
        elevation: 0.0,
        titleTextStyle: TextStyle(
          color: AppColors.lightTextPrimary,
          fontSize: 20.0.sp,
          fontWeight: FontWeight.bold,
        ),
        iconTheme: const IconThemeData(
          color: AppColors.lightTextPrimary,
        )),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColors.primaryColor,
      unselectedItemColor: AppColors.lightTextSecondary,
      elevation: 20.0,
      backgroundColor: AppColors.lightBackgroundPrimary,
    ),
    cardColor: AppColors.lightBackgroundSecondary,
    dividerColor: AppColors.lightBorderColor,
    textTheme: const TextTheme(
      bodyLarge: TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 18.0,
        color: AppColors.lightTextPrimary,
      ),
      bodyMedium: TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 14.0,
        color: AppColors.lightTextPrimary, // or lightTextSecondary if appropriate
        height: 1.3,
      ),
      titleMedium: TextStyle( // For subtitles
         fontWeight: FontWeight.w400,
         fontSize: 14.0,
         color: AppColors.lightTextSecondary,
      )
    ),
  );

  static ThemeData darkTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.darkBackgroundPrimary,
    primaryColor: AppColors.primaryColor,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primaryColor,
      surface: AppColors.darkBackgroundSecondary,
      error: AppColors.errorColor,
    ),
    appBarTheme: AppBarTheme(
        titleSpacing: 20.0,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: AppColors.darkBackgroundPrimary,
          statusBarIconBrightness: Brightness.light,
        ),
        backgroundColor: AppColors.darkBackgroundPrimary,
        elevation: 0.0,
        titleTextStyle: TextStyle(
          color: AppColors.darkTextPrimary,
          fontSize: 20.0.sp,
          fontWeight: FontWeight.bold,
        ),
        iconTheme: const IconThemeData(
          color: AppColors.darkTextPrimary,
        )),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColors.primaryColor,
      unselectedItemColor: AppColors.darkTextSecondary,
      elevation: 20.0,
      backgroundColor: AppColors.darkBackgroundPrimary,
    ),
    cardColor: AppColors.darkBackgroundSecondary,
    dividerColor: AppColors.darkBorderColor,
    textTheme: const TextTheme(
      bodyLarge: TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 18.0,
        color: AppColors.darkTextPrimary,
      ),
      bodyMedium: TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 14.0,
        color: AppColors.darkTextPrimary,
        height: 1.3,
      ),
      titleMedium: TextStyle( // For subtitles
        fontWeight: FontWeight.w400,
        fontSize: 14.0,
        color: AppColors.darkTextSecondary,
      )
    ),
  );
}
