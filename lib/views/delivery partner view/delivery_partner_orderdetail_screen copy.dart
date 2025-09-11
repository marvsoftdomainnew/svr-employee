import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:slide_to_act/slide_to_act.dart';
import '../../viewmodels/delivery viewmodels/assigned_delivery_details_controller.dart';
import 'order_completion_screen.dart';

class OrderDetailsScreen extends StatefulWidget {
  final String orderId; // only ID
  const OrderDetailsScreen({super.key, required this.orderId});

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  late DeliveryDetailsController controller;
  late String orderStatus;

  @override
  void initState() {
    super.initState();
    controller = Provider.of<DeliveryDetailsController>(context, listen: false);
    controller.fetchDeliveryDetails(widget.orderId);
  }

  Future<void> _updateStatus(String newStatus) async {
    try {
      await controller.updateDeliveryStatus(newStatus);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Order marked as $newStatus")));
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("❌ Failed: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Order Details")),
      body: Consumer<DeliveryDetailsController>(
        builder: (context, controller, _) {
          if (controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (controller.errorMessage != null) {
            return Center(child: Text(controller.errorMessage!));
          }
          final details = controller.deliveryDetails;
          final delivery = details!.data;
          if (delivery == null) {
            return const Center(child: Text("No details found"));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Order No: ${delivery.order.orderNo}",
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text("User Name: ${delivery.order.user.name}"),
                        Text("Delivery Date: ${delivery.deliveryDate}"),
                        Text("Address: ${delivery.order.user.address}"),
                        Text(
                          "Status: ${delivery.status}",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: delivery.status == "pending"
                                ? Colors.orange
                                : delivery.status == "picked"
                                ? Colors.blue
                                : Colors.green,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                if (delivery.status == "pending") ...[
                  SlideAction(
                    outerColor: Colors.blue,
                    innerColor: Colors.white,
                    text: "Slide to Pick",
                    onSubmit: () async => await _updateStatus("picked"),
                  ),
                ] else if (delivery.status == "picked") ...[
                  SlideAction(
                    outerColor: Colors.green,
                    innerColor: Colors.white,
                    text: "Slide to Send OTP",
                    onSubmit: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              OrderCompletionScreen(order: delivery),
                        ),
                      );
                    },
                  ),
                ] else ...[
                  const Center(
                    child: Text(
                      "✅ Order Completed",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}
