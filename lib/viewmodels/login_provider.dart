import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:svr_employe/models/request/loginorsignup_request.dart';
import 'package:svr_employe/models/response/loginorsignup_response.dart';
import 'package:svr_employe/repositories/login_repository.dart';
import '../constants/app_keys.dart';

import '../services/network_exceptions.dart';
import '../services/sharedpreferences_service.dart';

class LoginProvider extends ChangeNotifier {
  final LoginRepository _authRepository = LoginRepository();
  late SharedPreferencesService preferencesService;

  bool _isLoading = false;
  String _errorMessage = "";
  LoginResponse? _response;

  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  LoginResponse? get response => _response;

  LoginProvider() {
    _initializePreferencesService();
  }

  Future<void> _initializePreferencesService() async {
    preferencesService = await SharedPreferencesService.getInstance();
  }

  Future<void> login(String username, String password) async {
    _setLoading(true);

    try {
      final request = LoginRequest(username: username, password: password);
      _response = await _authRepository.login(request);
      _errorMessage = "";

      debugPrint("✅ Raw status: ${_response?.status}");
      debugPrint("✅ Raw statusCode: ${_response?.statusCode}");
      debugPrint("✅ Raw message: ${_response?.message}");

      if (_response != null &&
          _response!.status == true &&
          _response!.statusCode == 200) {
        await preferencesService.setBool(AppKeys.isLoggedIn, true);
        await preferencesService.setString(AppKeys.token, _response!.data.token);

        // ✅ Save employee as JSON string (non-nullable safely)
        final employeeJson = jsonEncode(_response!.data.employee);
        await preferencesService.setString(AppKeys.user, employeeJson);
      } else {
        _errorMessage = _response?.message.trim().isNotEmpty == true
            ? _response!.message
            : "Something went wrong";
      }

    } catch (e, stack) {
      debugPrint("❌ Exception: $e");
      debugPrint("📌 StackTrace: $stack");

      if (e is DioException) {
        _errorMessage = NetworkExceptions.getErrorMessage(e);
      } else {
        _errorMessage = "Unexpected error: ${e.toString()}";
      }
    }

    _setLoading(false);
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}
