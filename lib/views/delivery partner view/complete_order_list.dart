import 'package:flutter/material.dart';

import 'delivery_partner_completedorder_details_screen.dart';

class CompletedOrdersScreen extends StatelessWidget {
  const CompletedOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy completed orders
    final List<Map<String, dynamic>> completedOrders = [
      {
        "id": 1001,
        "customer": "Rahul Sharma",
        "location": "Sector 21, Noida",
        "status": "Delivered",
      },
      {
        "id": 1002,
        "customer": "Anjali Verma",
        "location": "DLF Phase 3, Gurgaon",
        "status": "Delivered",
      },
      {
        "id": 1003,
        "customer": "Amit Kumar",
        "location": "Sector 62, Noida",
        "status": "Delivered",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Completed Orders"),
        backgroundColor: Colors.green,
      ),
      body: completedOrders.isEmpty
          ? const Center(
              child: Text(
                "No Completed Orders Yet",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.builder(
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
                    leading: CircleAvatar(
                      backgroundColor: Colors.green.shade100,
                      child: const Icon(Icons.check, color: Colors.green),
                    ),
                    title: Text("Order #${order["id"]}"),
                    subtitle: Text(
                      "${order["customer"]}\n${order["location"]}",
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.green.shade100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        "Delivered",
                        style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                      ),
                    ),
                    onTap: () {
                      // Navigate to detailed order screen
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              DeliveryPartnerCompletedorderScreen(order: order),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}

// /// ✅ Completed Order Details Screen (Read-Only)
// class CompletedOrderDetailsScreen extends StatelessWidget {
//   final Map<String, dynamic> order;
//   const CompletedOrderDetailsScreen({super.key, required this.order});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Order #${order["id"]}"),
//         backgroundColor: Colors.green,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Card(
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//           elevation: 3,
//           child: Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text("Customer: ${order["customer"]}",
//                     style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//                 const SizedBox(height: 8),
//                 Text("Location: ${order["location"]}"),
//                 const SizedBox(height: 8),
//                 Row(
//                   children: [
//                     const Icon(Icons.check_circle, color: Colors.green),
//                     const SizedBox(width: 6),
//                     Text(
//                       order["status"],
//                       style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
//                     ),
//                   ],
//                 ),
//                 const Spacer(),
//                 Center(
//                   child: Column(
//                     children: [
//                       Icon(Icons.verified, color: Colors.green.shade600, size: 50),
//                       const SizedBox(height: 8),
//                       const Text(
//                         "Order Delivered Successfully 🎉",
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.green,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
