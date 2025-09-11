import 'package:flutter/material.dart';

import '../../../Constants/app_colors.dart';
import '../../../models/response/service response/assigned_service_response.dart';
import '../../../models/response/service response/cart_spare_part_response.dart';
import '../../../widgets/extra_works_section.dart';
import '../../../widgets/payment_section.dart';


class BillingScreen extends StatelessWidget {
  final Data billingData;
  final List<CartItem> cartItems;

  const BillingScreen({
    super.key,
    required this.billingData,
    required this.cartItems,
  });

  @override
  Widget build(BuildContext context) {
    final extraWorks = ExtraWorkSectionState.extraWorks;

    // Merge cart items by name
    final Map<String, int> mergedItems = {};
    for (var item in cartItems) {
      final name = item.product.name;
      if (mergedItems.containsKey(name)) {
        mergedItems[name] = mergedItems[name]! + item.quantity;
      } else {
        mergedItems[name] = item.quantity;
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Billing Details"),
        backgroundColor: AppColors.primary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1️⃣ User Info
            _buildSectionContainer(
              title: "User Info",
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Name: ${billingData.user?.name ?? 'N/A'}"),
                  Text("Mobile: ${billingData.user?.mobile ?? 'N/A'}"),
                  Text("City: ${billingData.user?.city ?? 'N/A'}"),
                  Text("Address: ${billingData.user?.address ?? 'N/A'}"),
                  Text("Created At: ${billingData.createdAt ?? 'N/A'}"),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 2️⃣ Service Info
            _buildSectionContainer(
              title: "Service Info",
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Service: ${billingData.service?.name ?? 'N/A'}"),
                  Text("Amount: \$${billingData.amount ?? '0.00'}"),
                  Text("Description: ${billingData.description ?? 'N/A'}"),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 3️⃣ Payment Info
            _buildSectionContainer(
              title: "Payment Info",
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Payment Mode: ${billingData.payMode ?? 'N/A'}"),
                  Text(
                    "Payment Status: ${billingData.isPaymentDone == 1 ? 'Paid ✅' : 'Pending ⏳'}",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: billingData.isPaymentDone == 1
                          ? Colors.green
                          : Colors.orange,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 4️⃣ Cart Items / Spare Parts
            if (mergedItems.isNotEmpty)
              _buildSectionContainer(
                title: "Spare Parts",
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: mergedItems.entries.map((entry) {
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
                  }).toList(),
                ),
              ),
            const SizedBox(height: 16),

            // 5️⃣ Extra Works
            if (extraWorks.isNotEmpty)
              _buildSectionContainer(
                title: "Extra Work",
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: extraWorks
                      .map((w) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Text("• $w"),
                          ))
                      .toList(),
                ),
              ),
          ],
        ),
      ),
      PaymentSection(totalAmount: null,, originalTotal: null,, cartItems: [],)
    );
  }

  Widget _buildSectionContainer({
    required String title,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}
