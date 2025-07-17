import 'package:flutter/material.dart';
import 'package:svr_employe/Constants/app_colors.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  // Sample list of dummy orders
  final List<Map<String, String>> orders = const [
    {
      'name': 'John Doe',
      'date': 'July 15, 2025',
      'amount': '₹1200',
    },
    {
      'name': 'Alice Smith',
      'date': 'July 14, 2025',
      'amount': '₹850',
    },
    {
      'name': 'Michael Johnson',
      'date': 'July 13, 2025',
      'amount': '₹980',
    },
    {
      'name': 'John Doe',
      'date': 'July 15, 2025',
      'amount': '₹1200',
    },
    {
      'name': 'Alice Smith',
      'date': 'July 14, 2025',
      'amount': '₹850',
    },
    {
      'name': 'Michael Johnson',
      'date': 'July 13, 2025',
      'amount': '₹980',
    },
    {
      'name': 'John Doe',
      'date': 'July 15, 2025',
      'amount': '₹1200',
    },
    {
      'name': 'Alice Smith',
      'date': 'July 14, 2025',
      'amount': '₹850',
    },
    {
      'name': 'Michael Johnson',
      'date': 'July 13, 2025',
      'amount': '₹980',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Orders",style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
        elevation: 4,
        centerTitle: true,
      ),
      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
          itemCount: orders.length,
          itemBuilder: (context, index) {
            final order = orders[index];
            return Card(
              elevation: 2,
              margin: const EdgeInsets.only(bottom: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      order['name']!,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                        const SizedBox(width: 4),
                        Text(order['date']!, style: const TextStyle(color: Colors.grey)),
                        const Spacer(),
                        Text(
                          order['amount']!,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.teal,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        OutlinedButton.icon(
                          onPressed: () {
                            // Reject action
                          },
                          icon: const Icon(Icons.close, color: Colors.red),
                          label: const Text("Reject", style: TextStyle(color: Colors.red)),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.red),
                          ),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton.icon(
                          onPressed: () {
                            // Accept action
                          },
                          icon: const Icon(Icons.check_circle_outline),
                          label: const Text("Accept"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.teal,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
