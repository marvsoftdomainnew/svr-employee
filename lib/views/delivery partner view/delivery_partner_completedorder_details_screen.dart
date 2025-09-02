import 'package:flutter/material.dart';

class DeliveryPartnerCompletedorderScreen extends StatelessWidget {
  // const DeliveryPartnerCompletedorderScreen({super.key});

  final Map<String, dynamic> order;
  const DeliveryPartnerCompletedorderScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(" Completed Order #${order["id"]}"),
        backgroundColor: Colors.green,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Order Details",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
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
                      "Order #${order["id"]}",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.person, color: Colors.blue),
                      title: Text("Customer: ${order["customer"]}"),
                      subtitle: const Text("Phone: +91 98765 43210"),
                    ),
                    const ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        Icons.store_mall_directory,
                        color: Colors.orange,
                      ),
                      title: Text("Pickup"),
                      subtitle: Text("Warehouse A"),
                    ),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.location_on, color: Colors.red),
                      title: Text("Delivery: ${order["location"]}"),
                      subtitle: const Text("Sector 21, Noida"),
                    ),
                    const ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.payment, color: Colors.purple),
                      title: Text("Payment Mode"),
                      subtitle: Text("Cash on Delivery (COD)"),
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
                    _buildStep("Picked from Warehouse", true),
                    _buildStep("Out for Delivery", true),
                    _buildStep("Delivered Successfully", true),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 40),

            // Success Message
            Center(
              child: Column(
                children: [
                  Icon(Icons.verified, color: Colors.green.shade600, size: 50),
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
      ),
    );
  }

  // Helper Widget for Timeline Step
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
