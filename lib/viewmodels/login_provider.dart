import 'package:flutter/material.dart';
import '../models/request/loginorsignup_request.dart';
import '../models/response/loginorsignup_response.dart';
import '../repositories/login_repository.dart';
import '../roots/app_routes.dart';
import '../services/sharedpreferences_service.dart';
import '../constants/app_keys.dart';

class LoginProvider with ChangeNotifier {
  final LoginRepository _authRepository = LoginRepository();

  bool isLoading = false;
  String? errorMessage;
  LoginResponse? response;

  Future<bool> login(LoginRequest request) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final response = await _authRepository.login(request);

      if (response.status == true) {
        final prefsService = await SharedPreferencesService.getInstance();
        await prefsService.setBool(AppKeys.isLoggedIn, true);
        await prefsService.setString(AppKeys.token, response.data.token);
        // await prefsService.setString(AppKeys.role, role);

        return true; // ✅ ab success return karenge
      } else {
        errorMessage = response.message;
        return false;
      }
    } catch (e) {
      errorMessage = 'Failed to login';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  //  Future<void> logout(BuildContext context) async {
  //   final prefs = await SharedPreferencesService.getInstance();
  //   await prefs.remove(AppKeys.token);

  //   // Navigate to login screen
  //   Navigator.of(context).pushNamedAndRemoveUntil(AppRoutes.login, (route) => false);
  // }
}
