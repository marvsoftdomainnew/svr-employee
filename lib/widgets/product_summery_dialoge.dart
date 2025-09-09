import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import '../../Constants/app_colors.dart';
import '../viewmodels/send_otp_controller.dart';
import '../../viewmodels/order_controller.dart';
import '../models/response/service_request_response.dart';
import '../widgets/extra_works_section.dart';
import '../viewmodels/spare_parts_controller.dart';
import 'otp_dialoge.dart';

class SummaryDialog {
  static void show(
    BuildContext context, {
    required OrderController controller,
    required Data order,
    required bool showSpareParts,
    required bool showExtraWork,
  }) {
    final extraWorks = ExtraWorkSectionState.extraWorks;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16)),
        title: const Text("Service Summary"),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (showSpareParts) ...[
                const Text(
                  "Spare Parts:",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 6),
                // Spare parts listing can be added here if needed
                const SizedBox(height: 16),
              ],
              if (showExtraWork) ...[
                const Text(
                  "Extra Work:",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 6),
                if (extraWorks.isEmpty) const Text("No extra work added"),
                ...extraWorks.map((w) => Text("• $w")),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            child: const Text("Cancel"),
            onPressed: () => Navigator.pop(ctx),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
            ),
            child: const Text("Proceed"),
            onPressed: () async {
              Navigator.pop(ctx);

              final sendOtpController = Provider.of<SendOtpController>(
                context,
                listen: false,
              );

              final success = await sendOtpController.sendOtp(
                order.userId ?? '',
              );

              if (success) {
                Fluttertoast.showToast(
                  msg: "OTP sent successfully",
                  backgroundColor: AppColors.confirmGreen,
                );
                OtpDialog.show(context,
                    orderId: order.id ?? '', controller: controller, order: order);
              } else {
                Fluttertoast.showToast(
                  msg: sendOtpController.errorMessage ??
                      "Failed to send OTP. Try again.",
                  backgroundColor: Colors.red,
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
