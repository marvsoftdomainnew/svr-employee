import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:svr_employe/Constants/app_keys.dart';
import 'package:svr_employe/models/response/profile_response.dart';
import 'package:svr_employe/repositories/user_profile_repository.dart';
import 'package:svr_employe/roots/app_routes.dart';
import 'package:svr_employe/utils/util.dart';

class ProfileProvider with ChangeNotifier {
  final ProfileRepo _repo = ProfileRepo();

  bool _isLoading = false;
  String _errorMessage = '';
  EmployeeData? _profile;

  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  EmployeeData? get profile => _profile;

  // Call this on init
  Future<void> fetchProfile() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      final response = await _repo.getProfile();

      if (response.status == true && response.data != null) {
        _profile = response.data;
      } else {
        _errorMessage = response.message ?? 'Failed to load profile';
        SnackbarUtil.showError('Error', _errorMessage);
      }
    } catch (e) {
      _errorMessage = 'Something went wrong';
      SnackbarUtil.showError('Error', _errorMessage);
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppKeys.token);
    await prefs.remove(AppKeys.isLoggedIn);
    await prefs.remove(AppKeys.user);
    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.login,
      (route) => false,
    );
  }
}
