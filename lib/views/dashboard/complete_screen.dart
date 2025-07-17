import 'package:flutter/material.dart';
import 'package:svr_employe/Constants/app_colors.dart';

class CompletedScreen extends StatelessWidget {
  const CompletedScreen({super.key});

  final List<Map<String, String>> completedOrders = const [
    {
      'name': 'Ramesh Kumar',
      'date': 'July 12, 2025',
      'amount': '₹1,500',
    },
    {
      'name': 'Sneha Iyer',
      'date': 'July 11, 2025',
      'amount': '₹900',
    },
    {
      'name': 'Amit Verma',
      'date': 'July 10, 2025',
      'amount': '₹1,050',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
        title: const Text("Completed Orders",style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,

        elevation: 4,
        centerTitle: true,
      ),
      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.fromLTRB(16,60,16,16),
          itemCount: completedOrders.length,
          itemBuilder: (context, index) {
            final order = completedOrders[index];
            return Card(
              color: Colors.green[50],
              elevation: 2,
              margin: const EdgeInsets.only(bottom: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: const Icon(Icons.verified, color: Colors.green, size: 32),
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
