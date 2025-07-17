import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../Constants/app_colors.dart';
import '../../viewmodels/order_controller.dart';
import '../../viewmodels/send_otp_controller.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {

  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<OrderController>(context, listen: false).fetchOrders()
    );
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

    return Scaffold(
      appBar: AppBar(
        title: const Text("Services", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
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
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),

            itemCount: processingOrders.length,
            itemBuilder: (context, index) {
              final order = processingOrders[index];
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
                        order.user?.name ?? 'Unknown',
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
                          Text( _formatDate(order.createdAt), style: const TextStyle(color: Colors.grey)),
                          const Spacer(),
                          Text(
                            '₹${order.service?.rate ?? '0'}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColors.confirmGreen,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          // OutlinedButton.icon(
                          //   onPressed: () {
                          //     // Reject action
                          //   },
                          //   icon: const Icon(Icons.close, color: Colors.red),
                          //   label: const Text("Reject", style: TextStyle(color: Colors.red)),
                          //   style: OutlinedButton.styleFrom(
                          //     side: const BorderSide(color: Colors.red),
                          //   ),
                          // ),
                          // const SizedBox(width: 12),
                          ElevatedButton.icon(
                            onPressed: () async {
                              final userId = order.userId ?? '';
                              final id = order.id ?? '';
                              if (userId.isEmpty) return;
                              final sendOtpController = Provider.of<SendOtpController>(context, listen: false);
                              final success = await sendOtpController.sendOtp(userId);
                              if(success){
                                orderController.orders.removeWhere((element) => element.id == order.id);
                                orderController.notifyListeners();
                              }
                            },
                            icon: const Icon(Icons.check_circle_outline),
                            label: const Text("Accept"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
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
          );
        },
      ),
    );
  }
  }

