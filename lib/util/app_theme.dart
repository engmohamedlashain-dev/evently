import 'package:evently/util/app_colors.dart';
import 'package:evently/util/app_style.dart';
import 'package:flutter/material.dart';


class AppTheme {
  static final ThemeData lighttheme = ThemeData(
      primaryColor: AppColors.primarylight,
    appBarTheme: AppBarTheme(
      color: AppColors.primarylight,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(30),
            bottomRight:  Radius.circular(30),
          )
      ),

    ),
    scaffoldBackgroundColor: AppColors.white,
        textTheme: TextTheme(
      titleMedium: AppStyle.bold20black,
            headlineMedium: AppStyle.medium16primary,
            headlineSmall: AppStyle.medium16white,

  ),
      bottomNavigationBarTheme:BottomNavigationBarThemeData(
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: AppColors.white,
          showUnselectedLabels: true,
          unselectedItemColor: AppColors.white,
          selectedLabelStyle: AppStyle.bold12white,
      backgroundColor: Colors.transparent
  ),

focusColor: AppColors.white

      );

  static final ThemeData darktheme = ThemeData(
      primaryColor: AppColors.primarydark,
      focusColor: AppColors.primarylight,

      appBarTheme: AppBarTheme(
          color: AppColors.primarydark
        ,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight:  Radius.circular(30),
            )
        ),
      ),
      scaffoldBackgroundColor: AppColors.primarydark,
    textTheme: TextTheme(
    titleMedium: AppStyle.bold20white,
        headlineSmall: AppStyle.medium16white,
      headlineMedium: AppStyle.medium16white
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
