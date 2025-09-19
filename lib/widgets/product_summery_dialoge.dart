import 'package:flutter/material.dart';
import '../../Constants/app_colors.dart';
import '../models/response/service response/cart_spare_part_response.dart';
import '../viewmodels/service viewmodels/assigned_service_controller.dart';
import '../models/response/service response/assigned_service_response.dart';
import '../views/service veiw/dashboard/service_billing_screen.dart';
import '../widgets/extra_works_section.dart';

class SummaryDialog {
  static void show(
    BuildContext context, {
    required AssignedServiceController controller,
    required Data order,
    required bool showSpareParts,
    required bool showExtraWork,
    required List<CartItem> cartItems,
  }) {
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
              // Spare Parts
              if (cartItems.isNotEmpty) ...[
                const Text(
                  "Spare Parts:",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 6),
                ...mergedItems.entries.map((entry) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            entry.key,
                            style: const TextStyle(fontSize: 14),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(
                          "x${entry.value}",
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

              // Extra Work
              if (extraWorks.isNotEmpty) ...[
                const Text(
                  "Extra Work:",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 6),
                ...extraWorks.map(
                  (w) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Text("• $w"),
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // ✅ Agar dono empty ho
              if (cartItems.isEmpty && extraWorks.isEmpty)
                const Text(
                  "No spare parts or extra work selected",
                  style: TextStyle(
                    fontSize: 14,
                    fontStyle: FontStyle.italic,
                    color: Colors.grey,
                  ),
                ),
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
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      BillingScreen(billingData: order, cartItems: cartItems),
                ),
              );
            },
            child: const Text("Proceed"),
          ),
        ],
      ),
    );
  }
}
