import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:svr_employe/Constants/app_colors.dart';
import '../../viewmodels/order_controller.dart';

class RejectedScreen extends StatefulWidget {
  const RejectedScreen({super.key});

  @override
  State<RejectedScreen> createState() => _RejectedScreenState();
}

class _RejectedScreenState extends State<RejectedScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<OrderController>(context, listen: false).fetchOrders());
  }
  String _formatDate(String? rawDate) {
    if (rawDate == null) return '';
    try {
      final date = DateTime.parse(rawDate);
      return DateFormat('MMMM d, yyyy').format(date);
    } catch (e) {
      return rawDate;
    }
  }
  @override
  Widget build(BuildContext context) {
    final orderController = Provider.of<OrderController>(context);

    final rejectedOrders = orderController.orders
        .where((order) => order.status?.toLowerCase() == 'cancelled')
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Rejected", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
        elevation: 4,
      ),
      body: orderController.isLoading
          ? const Center(child: CircularProgressIndicator())
          : orderController.errorMessage != null
          ? Center(child: Text(orderController.errorMessage!))
          : rejectedOrders.isEmpty
          ? const Center(child: Text("No rejected Services found."))
          : ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
        itemCount: rejectedOrders.length,
        itemBuilder: (context, index) {
          final order = rejectedOrders[index];
          return Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: const Icon(Icons.cancel, color: Colors.red, size: 32),
              title: Text(
                order.user?.name ?? 'Unknown',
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
                      Text( _formatDate(order.createdAt), style: const TextStyle(color: Colors.grey)),
                    ],
                  ),
                ],
              ),
              trailing: Text(
                '₹${order.service?.rate ?? '0'}',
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
    );
  }
}
