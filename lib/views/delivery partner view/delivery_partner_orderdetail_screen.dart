import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:slide_to_act/slide_to_act.dart';
import 'package:svr_employe/Constants/app_colors.dart';
import '../../models/response/assigned_delivery_response.dart';
import '../../viewmodels/pickup_delivery_controller.dart';
import '../order_completion_screen.dart';

class OrderDetailsScreen extends StatefulWidget {
  final AssignedDeliveryData order;
  const OrderDetailsScreen({super.key, required this.order});

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  late String orderStatus;

  @override
  void initState() {
    super.initState();
    orderStatus = widget.order.status;
  }

  Future<void> _updateStatus(String newStatus) async {
    final pickupController = Provider.of<PickupDeliveryController>(
      context,
      listen: false,
    );

    try {
      if (newStatus == "picked") {
        await pickupController.pickupDelivery(widget.order.id);
      }
      // yahan pe agar "delivered" ke liye alag repo/controller hai
      // to usko call karna hoga, abhi demo ke liye sirf pickup kiya hai.

      setState(() {
        orderStatus = newStatus;
      });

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
    final order = widget.order;

    return Scaffold(
      appBar: AppBar(
        title: Text("Order #${order.orderId}"),
        backgroundColor: Colors.blue,
        elevation: 0,
      ),
      body: Consumer<PickupDeliveryController>(
        builder: (context, controller, _) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Order Summary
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
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: Colors.blue.shade100,
                              child: const Icon(
                                Icons.shopping_bag,
                                color: Colors.blue,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              "Order #${order.orderId}",
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            const Icon(Icons.person, color: Colors.grey),
                            const SizedBox(width: 8),
                            Text(
                              "Employee ID: ${order.employeeId}",
                              style: const TextStyle(fontSize: 16),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(Icons.date_range, color: Colors.red),
                            const SizedBox(width: 8),
                            Text(
                              "Delivery Date: ${order.deliveryDate}",
                              style: const TextStyle(fontSize: 16),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Status
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        const Icon(Icons.info, color: Colors.teal),
                        const SizedBox(width: 10),
                        Text(
                          "Status: ",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[700],
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          orderStatus.toUpperCase(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: orderStatus == "pending"
                                ? Colors.orange
                                : orderStatus == "picked"
                                ? Colors.blue
                                : Colors.green,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // Action Buttons
                if (controller.isLoading)
                  const Center(child: CircularProgressIndicator())
                else if (orderStatus == "pending") ...[
                  Builder(
                    builder: (context) {
                      final GlobalKey<SlideActionState> _key = GlobalKey();
                      return SlideAction(
                        key: _key,
                        outerColor: Colors.blue,
                        innerColor: Colors.white,
                        text: "Slide to Pick",
                        textStyle: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                        sliderButtonIcon: const Icon(
                          Icons.local_shipping,
                          color: Colors.blue,
                        ),
                        onSubmit: () async {
                          await _updateStatus("picked");
                          _key.currentState?.reset(); // reset after action
                        },
                      );
                    },
                  ),
                ] else if (orderStatus == "picked") ...[
                  Builder(
                    builder: (context) {
                      final GlobalKey<SlideActionState> _key = GlobalKey();
                      return SlideAction(
                        key: _key,
                        outerColor: Colors.green,
                        innerColor: Colors.white,
                        text: "Slide to Complete",
                        textStyle: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                        sliderButtonIcon: const Icon(
                          Icons.done_all,
                          color: Colors.green,
                        ),
                        onSubmit: () async {
                          // yahan direct status update mat karo, pehle nayi screen pe bhejo
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  OrderCompletionScreen(order: widget.order),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ] else ...[
                  Center(
                    child: Text(
                      "✅ Order Completed",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.green[700],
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
