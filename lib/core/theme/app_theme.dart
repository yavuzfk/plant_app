import 'package:flutter/material.dart';

import '../constants/app_constants.dart';
import 'app_colors.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.backgroundLight,
    primaryColor: AppColors.primaryGreen,

    colorScheme: const ColorScheme.light(
      primary: AppColors.primaryGreen,
      onPrimary: Colors.white,
      surface: Colors.white,
    ),

    // Using system fonts (SF Pro for iOS, Roboto for Android)
    fontFamily: 'SF Pro Text',

    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontSize: AppConstants.fontSizeTitle,
        fontWeight: FontWeight.w700,
        color: AppColors.textMain,
        height: AppConstants.lineHeightNormal,
      ),
      displayMedium: TextStyle(
        fontSize: AppConstants.fontSizeHeading,
        fontWeight: FontWeight.w700,
        color: AppColors.textMain,
      ),
      bodyLarge: TextStyle(
        fontSize: AppConstants.fontSizeMedium,
        fontWeight: FontWeight.w400,
        color: AppColors.textSecondary,
        height: AppConstants.lineHeightRelaxed,
      ),
      bodyMedium: TextStyle(
        fontSize: AppConstants.fontSizeBody,
        fontWeight: FontWeight.w400,
        color: AppColors.textSecondary,
      ),
      labelLarge: TextStyle(
        fontSize: AppConstants.fontSizeMedium,
        fontWeight: FontWeight.w600,
        color: Colors.white,
        letterSpacing: AppConstants.letterSpacingButton,
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryGreen,
        foregroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
        ),
        padding: const EdgeInsets.symmetric(vertical: AppConstants.spacingLarge),
        minimumSize: const Size(double.infinity, AppConstants.defaultButtonHeight),
      ),
    ),

    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: true,
      backgroundColor: AppColors.primaryGreen,
      foregroundColor: Colors.white,
    ),
  );
}
