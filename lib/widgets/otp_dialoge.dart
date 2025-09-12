import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import '../../Constants/app_colors.dart';
import '../viewmodels/service viewmodels/assigned_service_controller.dart';
import '../models/response/service response/assigned_service_response.dart';
import '../viewmodels/service viewmodels/verify_service_verify_otp_controller.dart';

class OtpDialog {
  static void show(
    BuildContext context, {
    required String orderId,
    required AssignedServiceController controller,
    required Data order,
  }) {
    final TextEditingController otpController = TextEditingController();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => WillPopScope(
        onWillPop: () async => false,
        child: AlertDialog(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16)),
          title: const Text('OTP Verification'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('OTP has been sent to your mobile number.'),
              const SizedBox(height: 16),
              TextField(
                controller: otpController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Enter OTP',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                final otp = otpController.text.trim();
                if (otp.isEmpty) {
                  Fluttertoast.showToast(
                    msg: "Please enter OTP",
                    backgroundColor: Colors.red,
                  );
                  return;
                }

                final verifyOtpController = Provider.of<VerifyServiceVerifyOtpController>(
                  context,
                  listen: false,
                );

                final success = await verifyOtpController.verifyOtp(
                  orderId,
                  int.parse(otp),
                );

                if (success) {
                  controller.orders.removeWhere(
                    (element) => element.id == order.id,
                  );
                  controller.notifyListeners();
                  Navigator.of(ctx).pop();
                  Navigator.of(context).pop(); // close detail screen
                  Fluttertoast.showToast(
                    msg: "OTP Verified",
                    backgroundColor: AppColors.confirmGreen,
                  );
                } else {
                  Fluttertoast.showToast(
                    msg: verifyOtpController.errorMessage ?? 'Verification failed',
                    backgroundColor: Colors.red,
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
              ),
              child: const Text('Verify'),
            ),
          ],
        ),
      ),
    );
  }
}
