import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../Constants/app_colors.dart';
import '../../viewmodels/delivery viewmodels/assigned_delivery_controller.dart';
import 'delivery_completedorder_details_screen.dart';

class CompletedOrdersScreen extends StatelessWidget {
  const CompletedOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Completed Orders", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        backgroundColor: AppColors.primary,
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: Consumer<AssignedDeliveryController>(
        builder: (context, controller, _) {
          if (controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.errorMessage != null) {
            return Center(
              child: Text(
                controller.errorMessage!,
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          // ✅ Sirf delivered orders filter karo
          final completedOrders = controller.deliveries
              .where((delivery) => delivery.status == "delivered")
              .toList();

          if (completedOrders.isEmpty) {
            return const Center(
              child: Text(
                "No Completed Orders Yet",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            );
          }

          return ListView.builder(
            itemCount: completedOrders.length,
            padding: const EdgeInsets.all(12),
            itemBuilder: (context, index) {
              final order = completedOrders[index];
              return Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                elevation: 3,
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  title: Text("${order.order?.orderNo ?? ""}"),
                  subtitle: Text(
                    "${order.order?.amount}\n${order.deliveredAt ?? ""}",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      "Delivered",
                      style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            DeliveryPartnerCompletedorderScreen(
                              orderId: order.id,
                            ),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
