import 'package:flutter/material.dart';

import 'delivery_partner_orderdetail_screen.dart';

class DeliveryPartnerHomeScreen extends StatefulWidget {
  const DeliveryPartnerHomeScreen({super.key});

  @override
  State<DeliveryPartnerHomeScreen> createState() =>
      _DeliveryPartnerHomeScreenState();
}

class _DeliveryPartnerHomeScreenState extends State<DeliveryPartnerHomeScreen> {
  String selectedTab = "pending"; // default selected

  // Dummy data
  final List<Map<String, dynamic>> orders = [
    {"id": 1001, "customer": "Rahul Sharma", "location": "Sector 21", "status": "pending"},
    {"id": 1002, "customer": "Amit Verma", "location": "MG Road", "status": "picked"},
    {"id": 1003, "customer": "Neha Gupta", "location": "Cyber City", "status": "pending"},
    {"id": 1004, "customer": "Rohit Singh", "location": "DLF Phase 3", "status": "picked"},
    {"id": 1005, "customer": "Suman Joshi", "location": "Palam Vihar", "status": "pending"},
  ];

  @override
  Widget build(BuildContext context) {
    // Count orders
    int pendingCount = orders.where((o) => o["status"] == "pending").length;
    int pickedCount = orders.where((o) => o["status"] == "picked").length;

    // Filter orders based on tab
    final filteredOrders =
        orders.where((o) => o["status"] == selectedTab).toList();

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              "Dashboard",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
            ),
          ),

          // Counts Row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: _countCard("Pending Orders", pendingCount, Colors.orange),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _countCard("Picked Orders", pickedCount, Colors.blue),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Tabs Row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _tabOption("Pending", "pending"),
                const SizedBox(width: 12),
                _tabOption("Picked", "picked"),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Orders List
          Expanded(
            child: filteredOrders.isEmpty
                ? const Center(
                    child: Text("No orders available"),
                  )
                : ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: filteredOrders.length,
                    itemBuilder: (context, index) {
                      final order = filteredOrders[index];
                      final isPending = order["status"] == "pending";

                      return Card(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        elevation: 3,
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: isPending
                                ? Colors.orange.shade100
                                : Colors.blue.shade100,
                            child: Icon(
                              Icons.shopping_bag,
                              color: isPending ? Colors.orange : Colors.blue,
                            ),
                          ),
                          title: Text("Order #${order["id"]}"),
                          subtitle: Text(
                              "Customer: ${order["customer"]}\nLocation: ${order["location"]}"),
                          trailing: Text(
                            isPending ? "Pending" : "Picked",
                            style: TextStyle(
                              color: isPending ? Colors.orange : Colors.blue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          onTap: () {
                            // Navigate to order details
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => OrderDetailsScreen(order: order),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // Reusable Tab Option
  Widget _tabOption(String label, String mode) {
    final bool isSelected = selectedTab == mode;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedTab = mode;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? Colors.blue : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.blue),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.blue,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Reusable Count Card
  Widget _countCard(String title, int count, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(
            "$count",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            style: TextStyle(
              fontSize: 14,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

