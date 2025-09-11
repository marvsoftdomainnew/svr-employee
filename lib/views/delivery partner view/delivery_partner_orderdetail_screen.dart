import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:slide_to_act/slide_to_act.dart';
import '../../Constants/app_colors.dart';
import '../../viewmodels/delivery viewmodels/assigned_delivery_details_controller.dart';
import '../../viewmodels/delivery viewmodels/send_deliveryotp_controller.dart';
import 'order_completion_screen.dart';

class OrderDetailsScreen extends StatefulWidget {
  final String orderId; // only ID
  const OrderDetailsScreen({super.key, required this.orderId});

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  late DeliveryDetailsController controller;

  @override
  void initState() {
    super.initState();
    controller = Provider.of<DeliveryDetailsController>(context, listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.fetchDeliveryDetails(widget.orderId);
    });
  }

  Future<void> _updateStatus(String newStatus) async {
    try {
      await controller.updateDeliveryStatus(newStatus);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("✅ Order marked as $newStatus")));
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("❌ Failed: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f6fa),
      appBar: AppBar(
        title: const Text("Order Details"),
        centerTitle: true,
        backgroundColor: AppColors.primary,
        // flexibleSpace: Container(
        //   decoration: const BoxDecoration(
        //     gradient: LinearGradient(
        //       colors: [Color(0xff6a11cb), Color(0xff2575fc)],
        //       begin: Alignment.topLeft,
        //       end: Alignment.bottomRight,
        //     ),
        //   ),
        // ),
        elevation: 0,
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
                style: const TextStyle(color: Colors.red, fontSize: 16),
              ),
            );
          }
          final details = controller.deliveryDetails;
          if (details == null || details.data == null) {
            return const Center(child: Text("No details found"));
          }
          final delivery = details.data!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // 🟢 Order Info Card
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: LinearGradient(
                      colors: [Colors.white.withOpacity(0.9), Colors.white],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Icon(LucideIcons.package, color: Colors.deepPurple),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              "Order No: ${delivery.order.orderNo}",
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 20),
                      Row(
                        children: [
                          Icon(LucideIcons.user, color: Colors.teal),
                          const SizedBox(width: 10),
                          Text(delivery.order.user.name),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Icon(LucideIcons.phone, color: Colors.blue),
                          const SizedBox(width: 10),
                          Text(" ${delivery.order.user.mobile}"),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Icon(LucideIcons.calendar, color: Colors.blue),
                          const SizedBox(width: 10),
                          Text("Delivery Date: ${delivery.deliveryDate}"),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Icon(LucideIcons.mapPin, color: Colors.orange),
                          const SizedBox(width: 10),
                          Expanded(child: Text(delivery.order.user.address)),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Icon(LucideIcons.info, color: Colors.purple),
                          const SizedBox(width: 10),
                          Text(
                            "Order Status: ${delivery.status[0].toUpperCase()}${delivery.status.substring(1)}",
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
                      const SizedBox(height: 10),

                      Row(
                        children: [
                          Icon(
                            delivery.order.isPaymentDone == 1
                                ? LucideIcons.badgeCheck
                                : Icons.error,
                            color: delivery.order.isPaymentDone == 1
                                ? Colors.green
                                : Colors.red,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            "Payment Status: ${delivery.order.isPaymentDone == 1 ? "Paid" : "Pending"}",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: delivery.order.isPaymentDone == 1
                                  ? Colors.green
                                  : Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                // 🟢 Action Buttons
                if (delivery.status == "pending") ...[
                  SlideAction(
                    outerColor: Colors.blueAccent,
                    innerColor: Colors.white,
                    elevation: 4,
                    borderRadius: 100,
                    text: "Slide to Pick",
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    onSubmit: () async => await _updateStatus("picked"),
                  ),
                ] else if (delivery.status == "picked") ...[
                  Consumer<SendDeliveryotpController>(
                    builder: (context, otpController, _) {
                      return SlideAction(
                        outerColor: Colors.green,
                        innerColor: Colors.white,
                        elevation: 4,
                        borderRadius: 100,
                        text: "Slide to Send OTP",
                        textStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        onSubmit: () async {
                          bool success = await otpController.sendDeliveryOtp(
                            delivery.order.user.id,
                          );
                          if (success) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  "✅ OTP sent: ${otpController.otp}",
                                ),
                              ),
                            );
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    OrderCompletionScreen(order: delivery),
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  "❌ Failed to send OTP: ${otpController.errorMessage}",
                                ),
                              ),
                            );
                          }
                        },
                      );
                    },
                  ),

                  // SlideAction(
                  //   outerColor: Colors.green,
                  //   innerColor: Colors.white,
                  //   elevation: 4,
                  //   borderRadius: 100,
                  //   text: "Slide to Send OTP",
                  //   textStyle: const TextStyle(
                  //     fontSize: 16,
                  //     fontWeight: FontWeight.bold,
                  //     color: Colors.white,
                  //   ),
                  //   onSubmit: () {
                  //     Navigator.push(
                  //       context,
                  //       MaterialPageRoute(
                  //         builder: (_) =>
                  //             OrderCompletionScreen(order: delivery),
                  //       ),
                  //     );
                  //   },
                  // ),
                ] else ...[
                  const Center(
                    child: Text(
                      "🎉 Order Completed",
                      style: TextStyle(
                        fontSize: 20,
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
