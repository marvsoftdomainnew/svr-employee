import 'package:flutter/material.dart';
import 'package:svr_employe/repositories/send_otp_repository.dart';

class SendOtpController with ChangeNotifier {
  final SendOtpRepository _repository = SendOtpRepository();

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