import 'package:flutter/material.dart';
import 'package:slide_to_act/slide_to_act.dart';
import '../models/response/delivery reponse/assigned_delivery_response.dart';

class OrderCompletionScreen extends StatefulWidget {
  final AssignedDeliveryData order;

  const OrderCompletionScreen({super.key, required this.order});

  @override
  State<OrderCompletionScreen> createState() => _OrderCompletionScreenState();
}

class _OrderCompletionScreenState extends State<OrderCompletionScreen> {
  String? selectedPayment; // Cash or Online

  @override
  Widget build(BuildContext context) {
    final order = widget.order;

    return Scaffold(
      appBar: AppBar(
        title: Text("Complete Order #${order.orderId}"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order summary card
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
                      "Order ID: ${order.orderId}",
                      style: const TextStyle(
                        fontSize: 18, 
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text("Employee ID: ${order.employeeId}"),
                    const SizedBox(height: 8),
                    Text("Delivery Date: ${order.deliveryDate}"),
                    const SizedBox(height: 8),
                    Text("Status: ${order.status}"),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Payment section
            if (order.status == "picked") ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Text(
                    "✅ Paid",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              Builder(
                builder: (context) {
                  final GlobalKey<SlideActionState> _key = GlobalKey();
                  return SlideAction(
                    key: _key,
                    outerColor: Colors.green,
                    innerColor: Colors.white,
                    text: "Slide to Confirm",
                    textStyle: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    sliderButtonIcon: const Icon(
                      Icons.check,
                      color: Colors.green,
                    ),
                    onSubmit: () async {
                      // Direct confirm (picked flow)
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Order confirmed (picked flow)"),
                        ),
                      );
                    },
                  );
                },
              ),
            ] else ...[
              // Payment selection
              const Text(
                "Select Payment Method:",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          selectedPayment = "Cash";
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: selectedPayment == "Cash"
                            ? Colors.blue
                            : Colors.grey.shade300,
                        minimumSize: const Size(double.infinity, 48),
                      ),
                      child: Text(
                        "Cash",
                        style: TextStyle(
                          color: selectedPayment == "Cash"
                              ? Colors.white
                              : Colors.black,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          selectedPayment = "Online";
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: selectedPayment == "Online"
                            ? Colors.blue
                            : Colors.grey.shade300,
                        minimumSize: const Size(double.infinity, 48),
                      ),
                      child: Text(
                        "Online",
                        style: TextStyle(
                          color: selectedPayment == "Online"
                              ? Colors.white
                              : Colors.black,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // Slide only after payment selection
              Builder(
                builder: (context) {
                  final GlobalKey<SlideActionState> _key = GlobalKey();
                  return SlideAction(
                    sliderRotate: false,
                    key: _key,
                    outerColor: Colors.green,
                    innerColor: Colors.white,
                    text: "Slide to Confirm",
                    textStyle: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    sliderButtonIcon: const Icon(
                      Icons.check,
                      color: Colors.green,
                    ),
                    onSubmit: () async {
                      if (selectedPayment == null) {
                        // Reset + Error if no payment selected
                        _key.currentState?.reset();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              "⚠️ Please choose a payment method first",
                            ),
                          ),
                        );
                        return;
                      }

                      // Success flow
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            "Order confirmed with $selectedPayment payment",
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}
