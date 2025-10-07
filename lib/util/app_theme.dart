import 'package:evently/util/app_colors.dart';
import 'package:evently/util/app_style.dart';
import 'package:flutter/material.dart';


class AppTheme {
  static final ThemeData lighttheme = ThemeData(
      primaryColor: AppColors.primarylight,
    scaffoldBackgroundColor: AppColors.white,
        textTheme: TextTheme(
      titleMedium: AppStyle.bold20black,

  ),
      bottomNavigationBarTheme:BottomNavigationBarThemeData(
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: AppColors.white,
          showUnselectedLabels: true,
          unselectedItemColor: AppColors.white,
          selectedLabelStyle: AppStyle.bold12white,
      backgroundColor: Colors.transparent
  )
      );

  static final ThemeData darktheme = ThemeData(
      primaryColor: AppColors.primarydark,
      scaffoldBackgroundColor: AppColors.primarydark,
    textTheme: TextTheme(
    titleMedium: AppStyle.bold20white,
  ),
  bottomNavigationBarTheme:BottomNavigationBarThemeData(
    backgroundColor: Colors.transparent,
    elevation: 0,
    type: BottomNavigationBarType.fixed,
    selectedItemColor: AppColors.white,
    showUnselectedLabels: true,
    unselectedItemColor: AppColors.white,
    selectedLabelStyle: AppStyle.bold12white,
  )
     );
}
