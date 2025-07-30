import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:svr_employe/views/dashboard/profile_screen.dart';
import '../../Constants/app_colors.dart';
import '../../viewmodels/order_controller.dart';
import '../service_detail_screen.dart';

class ServiceScreen extends StatefulWidget {
  const ServiceScreen({super.key});

  @override
  State<ServiceScreen> createState() => _ServiceScreenState();
}

class _ServiceScreenState extends State<ServiceScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<OrderController>(context, listen: false).fetchOrders());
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
    final orderController = Provider.of<OrderController>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Services", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: AppColors.lightPrimary,
        foregroundColor: AppColors.black,
        automaticallyImplyLeading: false,
        elevation: 4,
      ),
      body: Builder(
        builder: (context) {
          if (orderController.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (orderController.errorMessage != null) {
            return Center(child: Text(orderController.errorMessage!));
          }

          final processingOrders = orderController.orders
              .where((order) => order.status?.toLowerCase() == 'processing')
              .toList();

          if (processingOrders.isEmpty) {
            return const Center(child: Text("No services available."));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: processingOrders.length,
            itemBuilder: (context, index) {
              final order = processingOrders[index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ServiceDetailScreen(order: order),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.05),
                    border: Border.all(color: AppColors.primary.withOpacity(0.3)),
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
                ),
              );
            },
          );
        },
      ),
    );
  }
}
