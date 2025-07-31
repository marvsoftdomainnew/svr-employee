import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

import '../models/request/loginorsignup_request.dart';
import '../models/response/loginorsignup_response.dart';
import '../repositories/login_repository.dart';
import '../roots/app_routes.dart';
import '../services/sharedpreferences_service.dart';
import '../services/network_exceptions.dart';
import '../constants/app_keys.dart';

class LoginProvider with ChangeNotifier {
  final LoginRepository _authRepository = LoginRepository();

  bool isLoading = false;
  String? errorMessage;
  LoginResponse? response;

  Future<void> login(LoginRequest request, BuildContext context) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final response = await _authRepository.login(request);

      if (response.status == true) {
        final prefsService = await SharedPreferencesService.getInstance();
        await prefsService.setBool(AppKeys.isLoggedIn, true);
        await prefsService.setString(AppKeys.token, response.data.token);
        Navigator.of(context).pushReplacementNamed(AppRoutes.dashboard);
      } else {
        errorMessage = response.message;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(errorMessage!)));
      }
    } catch (e) {
      errorMessage = 'Failed to login';
      if (e is DioError) {
        errorMessage = NetworkExceptions.getErrorMessage(e);
      } else {
        errorMessage = "Unexpected error occurred.";
      }

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(errorMessage!)));
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
