import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:svr_employe/Constants/app_colors.dart';
import '../../../models/response/service response/service_request_response.dart';
import '../../../viewmodels/delivery viewmodels/order_controller.dart';
import '../../../viewmodels/verify_otp_controller.dart';
import '../../service_detail_screen.dart';

class AcceptedScreen extends StatefulWidget {
  const AcceptedScreen({super.key});

  @override
  State<AcceptedScreen> createState() => _AcceptedScreenState();
}

class _AcceptedScreenState extends State<AcceptedScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => Provider.of<OrderController>(context, listen: false).fetchOrders(),
    );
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

    final verifiedOrders = orderController.orders
        .where((order) => order.status?.toLowerCase() == 'verified')
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Accepted",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.lightPrimary,
        foregroundColor: AppColors.black,
        automaticallyImplyLeading: false,
        elevation: 4,
      ),
      body: orderController.isLoading
          ? const Center(child: CircularProgressIndicator())
          : orderController.errorMessage != null
          ? Center(child: Text(orderController.errorMessage!))
          : verifiedOrders.isEmpty
          ? const Center(child: Text("No accepted services found."))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: verifiedOrders.length,
              itemBuilder: (context, index) {
                final order = verifiedOrders[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ServiceDetailScreen(
                          order: order,
                          // fromScreen: "AcceptedScreen",
                        ),
                      ),
                    );
                  },
                  child: Container(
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
                  ),
                );
              },
            ),
    );
  }
}
