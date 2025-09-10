import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:slide_to_act/slide_to_act.dart';
import '../../viewmodels/delivery viewmodels/assigned_delivery_details_controller.dart';
import '../order_completion_screen.dart';
import '../../models/response/delivery reponse/assigned_delivery_response.dart';

class OrderDetailsScreen extends StatefulWidget {
  final AssignedDeliveryData order;
  const OrderDetailsScreen({super.key, required this.order});

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  late DeliveryDetailsController controller;
  late String orderStatus;

  @override
  void initState() {
    super.initState();
    orderStatus = widget.order.status;
    controller = Provider.of<DeliveryDetailsController>(context, listen: false);
    controller.fetchDeliveryDetails(widget.order.id);
  }

  Future<void> _updateStatus(String newStatus) async {
    try {
      await controller.updateDeliveryStatus(newStatus);
      setState(() {
        orderStatus = newStatus;
      });
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Order marked as $newStatus")));
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("❌ Failed: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Order ${widget.order.order?.orderNo}"),
        backgroundColor: Colors.blue,
        elevation: 0,
      ),
      body: Consumer<DeliveryDetailsController>(
        builder: (context, controller, _) {
          if (controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.errorMessage != null) {
            return Center(child: Text(controller.errorMessage!));
          }

          final delivery = controller.deliveryDetails;
          if (delivery == null) {
            return const Center(child: Text("No details found"));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Delivery Details Card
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
                          "Order No: ${widget.order.order?.orderNo}",
                          style: const TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "User Name: ${widget.order.order?.user ?? 'N/A'}",
                          style: const TextStyle(fontSize: 16),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Delivery Date: ${delivery.deliveryDate}",
                          style: const TextStyle(fontSize: 16),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Address: ${delivery.address}",
                          style: const TextStyle(fontSize: 16),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Status: ${delivery.status?.toUpperCase() ?? 'PENDING'}",
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: delivery.status == "pending"
                                  ? Colors.orange
                                  : delivery.status == "picked"
                                      ? Colors.blue
                                      : Colors.green),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Slide action buttons
                if (delivery.status == "pending") ...[
                  Builder(
                    builder: (context) {
                      final GlobalKey<SlideActionState> _key = GlobalKey();
                      return SlideAction(
                        key: _key,
                        outerColor: Colors.blue,
                        innerColor: Colors.white,
                        text: "Slide to Pick",
                        textStyle: const TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold),
                        sliderButtonIcon: const Icon(
                          Icons.local_shipping,
                          color: Colors.blue,
                        ),
                        onSubmit: () async {
                          await _updateStatus("picked");
                          _key.currentState?.reset();
                        },
                      );
                    },
                  ),
                ] else if (delivery.status == "picked") ...[
                  Builder(
                    builder: (context) {
                      final GlobalKey<SlideActionState> _key = GlobalKey();
                      return SlideAction(
                        key: _key,
                        outerColor: Colors.green,
                        innerColor: Colors.white,
                        text: "Slide to Complete",
                        textStyle: const TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold),
                        sliderButtonIcon: const Icon(
                          Icons.done_all,
                          color: Colors.green,
                        ),
                        onSubmit: () {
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
