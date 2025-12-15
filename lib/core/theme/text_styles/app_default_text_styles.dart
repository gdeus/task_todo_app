import 'package:flutter/material.dart';
import 'package:task_todo_app/core/theme/colors/app_colors.dart';

/// Define App Default TextStyles.
abstract class AppDefaultTextStyles {
  static const TextStyle titleSmall = TextStyle(
    fontSize: 18,
    color: AppColors.primaryMidDarkColor,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle titleMedium = TextStyle(
    fontSize: 20,
    color: AppColors.primaryMidDarkColor,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle titleLarge = TextStyle(
    fontSize: 24,
    color: AppColors.primaryMidDarkColor,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    color: AppColors.primaryDarkColor,
    fontWeight: FontWeight.w400,
  );
  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    color: AppColors.primaryDarkColor,
    fontWeight: FontWeight.w400,
  );
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    color: AppColors.primaryDarkColor,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle labelSmall = TextStyle(
    fontSize: 12,
    color: Colors.white,
    fontWeight: FontWeight.w400,
  );
  static const TextStyle labelMedium = TextStyle(
    fontSize: 14,
    color: Colors.white,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle labelLarge = TextStyle(
    fontSize: 18,
    color: Colors.white,
    fontWeight: FontWeight.w600,
  );
}
