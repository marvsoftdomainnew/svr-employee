import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:svr_employe/Constants/app_colors.dart';
import '../../../viewmodels/service viewmodels/assigned_service_controller.dart';

class CompletedScreen extends StatefulWidget {
  const CompletedScreen({super.key});

  @override
  State<CompletedScreen> createState() => _CompletedScreenState();
}

class _CompletedScreenState extends State<CompletedScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<AssignedServiceController>(context, listen: false).fetchOrders());
  }

  String _formatDateTime(String? rawDate) {
    if (rawDate == null) return '';
    try {
      final date = DateTime.parse(rawDate);
      return DateFormat('MMM d, yyyy  h:mm a').format(date);
    } catch (e) {
      return rawDate;
    }
  }

  @override
  Widget build(BuildContext context) {
    final orderController = Provider.of<AssignedServiceController>(context);

    final completedOrders = orderController.orders
        .where((order) => order.status?.toLowerCase() == 'completed')
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Completed", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: AppColors.lightPrimary,
        foregroundColor: AppColors.black,
        automaticallyImplyLeading: false,
        elevation: 4,
      ),
      body: orderController.isLoading
          ? const Center(child: CircularProgressIndicator())
          : orderController.errorMessage != null
          ? Center(child: Text(orderController.errorMessage!))
          : completedOrders.isEmpty
          ? const Center(child: Text("No completed orders found."))
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: completedOrders.length,
        itemBuilder: (context, index) {
          final order = completedOrders[index];
          return Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.05),
                border: Border.all(
                  color: AppColors.primary.withOpacity(0.3),
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    order.service?.name ?? "No Service Name",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    order.service?.description ?? "No description",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        'Status: ${order.status ?? "N/A"}',
                        style: const TextStyle(color: Colors.green),
                      ),
                      const Spacer(),
                      Text(
                        _formatDateTime(order.createdAt),
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
            );
        },
      ),
    );
  }
}
