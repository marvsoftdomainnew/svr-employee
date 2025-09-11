import 'package:flutter/material.dart';

import '../../repositories/delivery repo/send_delivery_otp_repo.dart';

class SendDeliveryotpController with ChangeNotifier {
  final SendDeliveryOtpRepository _repository = SendDeliveryOtpRepository();

  bool isLoading = false;
  String? errorMessage;
  int? otp;

  Future<bool> sendDeliveryOtp(String userId) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final response = await _repository.getDeliveryOtp(userId);
      if (response.status == true) {
        otp = response.data?.otp;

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
