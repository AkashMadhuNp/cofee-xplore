import 'package:cofee_explorer/constant/color/colors.dart';
import 'package:flutter/material.dart';

ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  useMaterial3: true,
  colorScheme: ColorScheme.light(
    background: AppColors.lightGray,
    surface: AppColors.lightGray,
    primary: AppColors.primaryGreen,
    secondary: AppColors.accentYellow,
    onBackground: AppColors.darkGray,
    onSurface: AppColors.darkGray,
    onPrimary: Colors.white,
    onSecondary: AppColors.darkGray,
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: AppColors.primaryGreen,
    foregroundColor: Colors.white,
    elevation: 0,
  ),
  
);

ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  useMaterial3: true,
  colorScheme: ColorScheme.dark(
    background: AppColors.darkGrayDark,
    surface: AppColors.lightGrayDark,
    primary: AppColors.primaryGreenDark,
    secondary: AppColors.accentYellowDark,
    onBackground: AppColors.lightGray,
    onSurface: AppColors.lightGray,
    onPrimary: Colors.white,
    onSecondary: AppColors.darkGray,
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: AppColors.primaryGreenDark,
    foregroundColor: Colors.white,
    elevation: 0,
  ),
 
);
