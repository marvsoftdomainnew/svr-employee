import 'package:flutter/material.dart';

import '../services/sharedpreferences_service.dart';

class AppStateProvider with ChangeNotifier {
  final SharedPreferencesService _prefsService;

  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  AppStateProvider._(this._prefsService);

  static Future<AppStateProvider> create() async {
    final prefsService = await SharedPreferencesService.getInstance();
    return AppStateProvider._(prefsService);
  }


  void toggleTheme(bool isDark) {
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}
