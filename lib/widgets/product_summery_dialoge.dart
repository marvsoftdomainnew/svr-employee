import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import '../../Constants/app_colors.dart';
import '../models/response/service response/cart_spare_part_response.dart';
import '../viewmodels/send_otp_controller.dart';
import '../viewmodels/delivery viewmodels/order_controller.dart';
import '../models/response/service response/service_request_response.dart';
import '../widgets/extra_works_section.dart';
import 'otp_dialoge.dart';

class SummaryDialog {
  static void show(
    BuildContext context, {
    required OrderController controller,
    required Data order,
    required bool showSpareParts,
    required bool showExtraWork,
    required List<CartItem> cartItems, // ✅ param use karna hai
  }) {
    for (var item in cartItems) {
      debugPrint("RECEIVED => ${item.product.name} (x${item.quantity})");
    }
    final extraWorks = ExtraWorkSectionState.extraWorks;
    final Map<String, int> mergedItems = {};
    for (var item in cartItems) {
      final name = item.product.name;
      if (mergedItems.containsKey(name)) {
        mergedItems[name] = mergedItems[name]! + item.quantity;
      } else {
        mergedItems[name] = item.quantity;
      }
    }
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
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

                if (cartItems.isEmpty) const Text("No spare parts selected"),

                // cartItems ko merge karke ek map banao

                // UI me mergedItems dikhao
                ...mergedItems.entries.map((entry) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            entry.key, // Product name
                            style: const TextStyle(fontSize: 14),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(
                          "x${entry.value}", // Total quantity
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  );
                }),

                const SizedBox(height: 16),
              ],

              if (showExtraWork) ...[
                const Text(
                  "Extra Work:",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 6),

                if (extraWorks.isEmpty) const Text("No extra work added"),
                ...extraWorks.map(
                  (w) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Text("• $w"),
                  ),
                ),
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
                OtpDialog.show(
                  context,
                  orderId: order.id ?? '',
                  controller: controller,
                  order: order,
                );
              } else {
                Fluttertoast.showToast(
                  msg:
                      sendOtpController.errorMessage ??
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
