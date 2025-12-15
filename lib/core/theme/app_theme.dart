import 'package:flutter/material.dart';
import 'package:task_todo_app/core/theme/colors/app_colors.dart';
import 'package:task_todo_app/core/theme/text_styles/app_default_text_styles.dart';

/// Define App Theme.
abstract class AppTheme {
  static ThemeData light() {
    return ThemeData(fontFamily: 'Quicksand').copyWith(
      appBarTheme: AppBarTheme(
        titleTextStyle: AppDefaultTextStyles.titleMedium,
        backgroundColor: AppColors.primaryDarkColor,
      ),
      iconTheme: IconThemeData(color: AppColors.primaryLightColor),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          backgroundColor: AppColors.primaryLightColor,
          foregroundColor: Colors.black38,
          selectedForegroundColor: Colors.white,
          selectedBackgroundColor: AppColors.primaryBaseColor,
          textStyle: TextStyle(fontWeight: FontWeight.w600),
          overlayColor: AppColors.secundaryColor,
          side: BorderSide.none,
          shape: RoundedRectangleBorder(
            side: BorderSide.none,
            borderRadius: BorderRadiusGeometry.only(
              topLeft: Radius.circular(25),
              topRight: Radius.circular(5),
              bottomLeft: Radius.circular(5),
              bottomRight: Radius.circular(25),
            ),
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(
            AppColors.primaryMidDarkColor,
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(5),
            ),
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          foregroundColor: WidgetStatePropertyAll(
            AppColors.primaryMidDarkColor,
          ),
          backgroundColor: WidgetStatePropertyAll(AppColors.primaryLightColor),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(5),
              side: BorderSide(color: AppColors.primaryMidDarkColor),
            ),
          ),
        ),
      ),
      colorScheme: ColorScheme.light(
        primary: AppColors.primaryBaseColor,
        onPrimary: AppColors.backgroundColor,
        secondary: AppColors.backgroundColor,
        surface: AppColors.secundaryColor,
        error: const Color(0xFFD9534F),
      ),
      scaffoldBackgroundColor: AppColors.secundaryColor,
      textTheme: TextTheme(
        bodyLarge: AppDefaultTextStyles.bodyLarge,
        bodyMedium: AppDefaultTextStyles.bodyMedium,
        bodySmall: AppDefaultTextStyles.bodySmall,
        labelLarge: AppDefaultTextStyles.labelLarge,
        labelMedium: AppDefaultTextStyles.labelMedium,
        labelSmall: AppDefaultTextStyles.labelSmall,
        titleLarge: AppDefaultTextStyles.titleLarge,
        titleMedium: AppDefaultTextStyles.titleMedium,
        titleSmall: AppDefaultTextStyles.titleSmall,
        displayLarge: AppDefaultTextStyles.titleLarge,
        displayMedium: AppDefaultTextStyles.titleMedium,
        displaySmall: AppDefaultTextStyles.titleSmall,
      ),
    );
  }
}
