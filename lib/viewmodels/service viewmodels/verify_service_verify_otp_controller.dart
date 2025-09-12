import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

import '../../repositories/service repo/verify_service_verify_otp_repository.dart';

class VerifyServiceVerifyOtpController with ChangeNotifier {
  final VerifyServiceVerifyOtpRepository _repository = VerifyServiceVerifyOtpRepository();

  bool isLoading = false;
  String? errorMessage;

  Future<bool> verifyOtp(String id, int otp) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final response = await _repository.verifyOtp(id, otp);
      if (response.status == true) {
        return true;
      } else {
        errorMessage = response.message ?? 'Unknown error occurred.';
        return false;
      }
    } on DioError catch (e) {
      if (e.response != null && e.response?.data != null) {
        errorMessage = e.response?.data['message'] ?? 'Invalid request.';
      } else {
        errorMessage = 'Network error. Please try again.';
      }
      return false;
    } catch (e) {
      errorMessage = 'Failed to verify. Please try again later.';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
