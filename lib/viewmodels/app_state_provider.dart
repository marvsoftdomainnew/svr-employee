// import 'package:flutter/material.dart';

// import '../services/sharedpreferences_service.dart';

// class AppStateProvider with ChangeNotifier {
//   final SharedPreferencesService _prefsService;

//   ThemeMode _themeMode = ThemeMode.system;

//   ThemeMode get themeMode => _themeMode;

//   AppStateProvider._(this._prefsService);

//   static Future<AppStateProvider> create() async {
//     final prefsService = await SharedPreferencesService.getInstance();
//     return AppStateProvider._(prefsService);
//   }


//   void toggleTheme(bool isDark) {
//     _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
//     notifyListeners();
//   }
// }


import 'package:flutter/material.dart';
import '../Constants/app_keys.dart';
import '../services/sharedpreferences_service.dart';

class AppStateProvider with ChangeNotifier {
  final SharedPreferencesService _prefsService;

  ThemeMode _themeMode = ThemeMode.system;
  String _userRole = 'employee';

  AppStateProvider._(this._prefsService);

  /// Async factory
  static Future<AppStateProvider> create() async {
    final prefsService = await SharedPreferencesService.getInstance();
    final savedRole = prefsService.getString(AppKeys.role) ?? 'employee';

    final provider = AppStateProvider._(prefsService);
    provider._userRole = savedRole;
    return provider;
  }

  // ---------- Theme ----------
  ThemeMode get themeMode => _themeMode;

  void toggleTheme(bool isDark) {
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  // ---------- Role ----------
  String get userRole => _userRole;

  /// Update userRole in memory + SharedPreferences
  Future<void> setUserRole(String role) async {
    _userRole = role;
    await _prefsService.setString(AppKeys.role, role);
    notifyListeners();
  }
}
