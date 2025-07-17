import 'package:flutter/material.dart';
import 'package:svr_employe/Constants/app_colors.dart';

class RejectedScreen extends StatelessWidget {
  const RejectedScreen({super.key});

  final List<Map<String, String>> rejectedOrders = const [
    {
      'name': 'Neha Kapoor',
      'date': 'July 11, 2025',
      'amount': '₹1,000',
    },
    {
      'name': 'Rajiv Malhotra',
      'date': 'July 10, 2025',
      'amount': '₹850',
    },
    {
      'name': 'Divya Mehta',
      'date': 'July 9, 2025',
      'amount': '₹720',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
        title: const Text("Rejected Orders", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
        elevation: 4,
        centerTitle: true,
      ),
      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.fromLTRB(16,60,16,16),
          itemCount: rejectedOrders.length,
          itemBuilder: (context, index) {
            final order = rejectedOrders[index];
            return Card(
              color: Colors.red[50],
              elevation: 2,
              margin: const EdgeInsets.only(bottom: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: const Icon(Icons.cancel, color: Colors.red, size: 32),
                title: Text(
                  order['name']!,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.calendar_today, size: 14, color: Colors.grey),
                        const SizedBox(width: 4),
                        Text(order['date']!, style: const TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ],
                ),
                trailing: Text(
                  order['amount']!,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                    fontSize: 16,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
