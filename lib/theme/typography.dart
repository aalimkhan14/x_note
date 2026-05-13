import 'package:flutter/material.dart';
import 'package:x_note/theme/theme_exp.dart';

class AppTypography {
  static const TextTheme textTheme = TextTheme(
    headlineLarge: TextStyle(fontSize: 36, fontWeight: FontWeight.w600,color: AppColors.black),
    headlineMedium: TextStyle(fontSize: 24, fontWeight: FontWeight.w600,color: AppColors.black),
    headlineSmall: TextStyle(fontSize: 20, fontWeight: FontWeight.w600,color: AppColors.black),
    bodyLarge: TextStyle(fontSize: 16,fontWeight: FontWeight.w600, color: AppColors.black),
    bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.gray500),
    bodySmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.gray600),
  );
  static const TextTheme textThemeDark = TextTheme(
    headlineLarge: TextStyle(fontSize: 36, fontWeight: FontWeight.w600,color: AppColors.gray50),
    headlineMedium: TextStyle(fontSize: 24, fontWeight: FontWeight.w600,color: AppColors.gray50),
    headlineSmall: TextStyle(fontSize: 20, fontWeight: FontWeight.w600,color: AppColors.gray50),
    bodyLarge: TextStyle(fontSize: 16,fontWeight: FontWeight.w600, color: AppColors.gray50),
    bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.gray400),
    bodySmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.gray400),
  );
}