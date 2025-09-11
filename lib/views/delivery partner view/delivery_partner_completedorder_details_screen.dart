import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../viewmodels/delivery viewmodels/assigned_delivery_details_controller.dart';

class DeliveryPartnerCompletedorderScreen extends StatefulWidget {
  final String orderId;
  const DeliveryPartnerCompletedorderScreen({super.key, required this.orderId});

  @override
  State<DeliveryPartnerCompletedorderScreen> createState() =>
      _DeliveryPartnerCompletedorderScreenState();
}

class _DeliveryPartnerCompletedorderScreenState
    extends State<DeliveryPartnerCompletedorderScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<DeliveryDetailsController>(context, listen: false)
          .fetchDeliveryDetails(widget.orderId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Completed Order"),
        backgroundColor: Colors.green,
      ),
      body: Consumer<DeliveryDetailsController>(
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

          final delivery = controller.deliveryDetails?.data;
          if (delivery == null) {
            return const Center(child: Text("No details found."));
          }

          return SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Order Details",
                      style:
                          TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green.shade100,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        "Delivered",
                        style: TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Order Info Card
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Order No: ${delivery.order?.orderNo ?? "-"}",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 10),
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading:
                              const Icon(Icons.person, color: Colors.blue),
                          title: Text(
                              "Customer: ${delivery.order?.user?.name ?? "-"}"),
                          subtitle: Text(
                              "Phone: ${delivery.order?.user?.mobile ?? "-"}"),
                        ),
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.location_on,
                              color: Colors.red),
                          title: Text(
                              "Delivery Address: ${delivery.order?.user?.address ?? "-"}"),
                          subtitle: Text(
                              "${delivery.order?.user?.city ?? ""}, ${delivery.order?.user?.pincode ?? ""}"),
                        ),
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.payment,
                              color: Colors.purple),
                          title: const Text("Payment Mode"),
                          subtitle: Text(
                              delivery.order.payMode ?? "Not Available"),
                        ),
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.currency_rupee,
                              color: Colors.green),
                          title: const Text("Amount"),
                          subtitle: Text(
                              "${delivery.order.amount ?? "0"} ₹"),
                        ),
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.calendar_today,
                              color: Colors.orange),
                          title: const Text("Delivered At"),
                          subtitle: Text(delivery.deliveredAt ?? "-"),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Delivery Timeline
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Delivery Progress",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildStep("Picked from Warehouse",
                            delivery.pickupAt != null),
                        // _buildStep("Out for Delivery",
                        //     delivery.pickupAt != null &&
                        //         delivery.deliveredAt == null),
                        _buildStep("Delivered Successfully",
                            delivery.deliveredAt != null),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                // Success Message
                Center(
                  child: Column(
                    children: [
                      Icon(Icons.verified,
                          color: Colors.green.shade600, size: 50),
                      const SizedBox(height: 10),
                      const Text(
                        "Order Delivered Successfully 🎉",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStep(String text, bool isDone) {
    return Row(
      children: [
        Icon(
          isDone ? Icons.check_circle : Icons.radio_button_unchecked,
          color: isDone ? Colors.green : Colors.grey,
        ),
        const SizedBox(width: 12),
        Text(
          text,
          style: TextStyle(
            fontSize: 16,
            fontWeight: isDone ? FontWeight.bold : FontWeight.normal,
            color: isDone ? Colors.green.shade700 : Colors.grey,
          ),
        ),
      ],
    );
  }
}
