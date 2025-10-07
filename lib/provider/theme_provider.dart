import 'package:flutter/material.dart';

class AppThemeprovider extends ChangeNotifier {
  ThemeMode appTheme = ThemeMode.light;

  void changeTheme(ThemeMode newappTheme) {
    if (appTheme == newappTheme) {
      return;
    }
    appTheme = newappTheme;

    notifyListeners();
  }
}
