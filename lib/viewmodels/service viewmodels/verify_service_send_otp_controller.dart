import 'package:flutter/material.dart';
import 'package:svr_employe/repositories/service%20repo/verify_service_send_otp_repository.dart';

class VerifyServiceSendOtpController with ChangeNotifier {
  final VerifyServiceSendOtpRepository _repository = VerifyServiceSendOtpRepository();

  bool isLoading = false;
  String? errorMessage;
  int? otp;

  Future<bool> sendOtp(String userId) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final response = await _repository.getOtp(userId);
      if (response.status == true) {
        return true;
      } else {
        errorMessage = response.message ?? 'Unknown error occurred.';
        return false;
      }
    } catch (e) {
      errorMessage = 'Failed to fetch orders. Please try again later.';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
// ,c;l