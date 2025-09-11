import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:svr_employe/Constants/app_colors.dart';
import '../../../models/response/service response/assigned_service_response.dart';
import '../../../viewmodels/service viewmodels/assigned_service_controller.dart';
import '../../../viewmodels/verify_otp_controller.dart';
import '../service types/service_detail_screen.dart';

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
      () => Provider.of<AssignedServiceController>(context, listen: false).fetchOrders(),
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
    final orderController = Provider.of<AssignedServiceController>(context);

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
                final service = verifiedOrders[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ServiceDetailScreen(
                          service: service,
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
                          service.service?.name ?? "No Service Name",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          service.service?.description ?? "No description",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(color: Colors.black54),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Text(
                              'Status: ${service.status ?? "N/A"}',
                              style: const TextStyle(color: Colors.green),
                            ),
                            const Spacer(),
                            Text(
                              _formatDateTime(service.createdAt),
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
