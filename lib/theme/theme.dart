
import 'package:flutter/material.dart';
import 'package:x_note/theme/theme_exp.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    textTheme: AppTypography.textTheme,
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.white,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.black80,
      foregroundColor: AppColors.white
    ),
    colorScheme: ColorScheme.light(
      surface: AppColors.white,
      primary: AppColors.gray100,
      primaryContainer: AppColors.white,
      onPrimaryContainer: AppColors.black80,
      onPrimaryFixed: AppColors.gray50,
      primaryFixed: AppColors.gray500,
      outline: AppColors.lightBorder,
      outlineVariant: AppColors.lightBorder
    ),
  );

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    textTheme: AppTypography.textThemeDark,
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.black80,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.white,
      foregroundColor: AppColors.black80
    ),
    colorScheme: ColorScheme.dark(
      surface: AppColors.black80,
      primary: AppColors.black70,
      primaryContainer: AppColors.black80,
      onPrimaryContainer: AppColors.gray50,
      onPrimaryFixed: AppColors.black,
      primaryFixed: AppColors.gray500,
      outline: AppColors.darkBorder,
      outlineVariant: AppColors.darkBorder,
    ),
  );
}

extension ColorSchemaExt on ColorScheme{
  Color get normalLabel => primaryContainer;
  Color get activeLabel => onPrimaryContainer;
  Color get activeText  => onPrimaryFixed;
  Color get normalText  => primaryFixed;
  Color get outlineInputBorder => outlineVariant;
}

