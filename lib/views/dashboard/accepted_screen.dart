import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:svr_employe/Constants/app_colors.dart';
import '../../models/response/service_request_response.dart';
import '../../viewmodels/order_controller.dart';
import '../../viewmodels/verify_otp_controller.dart';

class AcceptedScreen extends StatefulWidget {
  const AcceptedScreen({super.key});

  @override
  State<AcceptedScreen> createState() => _AcceptedScreenState();
}

class _AcceptedScreenState extends State<AcceptedScreen> {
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

    final verifiedOrders = orderController.orders
        .where((order) => order.status?.toLowerCase() == 'verified')
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Accepted", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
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
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
        itemCount: verifiedOrders.length,
        itemBuilder: (context, index) {
          final order = verifiedOrders[index];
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
                          // TODO: Move back to rejected
                        },
                        icon: const Icon(Icons.cancel, color: Colors.red),
                        label: const Text("Reject", style: TextStyle(color: Colors.red)),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.red),
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton.icon(
                        onPressed: () {
                          final id = order.id ?? '';
                        _showOtpDialog(context, id, orderController, order);
                        },
                        icon: const Icon(Icons.check),
                        label: const Text("Complete"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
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
    );
  }
  void _showOtpDialog(BuildContext context, String id, OrderController controller, Data order) {
    final TextEditingController otpController = TextEditingController();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return WillPopScope(
          onWillPop: () async => false,
          child: AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            title: const Text('OTP Verification'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('OTP has been sent to your mobile number.'),
                const SizedBox(height: 16),
                TextField(
                  controller: otpController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Enter OTP',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () async {
                  final otp = otpController.text.trim();
                  if (otp.isNotEmpty) {
                    final verifyOtpController = Provider.of<VerifyOtpController>(context, listen: false);
                    final success = await verifyOtpController.verifyOtp(id, int.parse(otp));
                    if (success) {
                      controller.orders.removeWhere((element) => element.id == order.id);
                      controller.notifyListeners();
                      Navigator.of(context).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('OTP Verified')),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(verifyOtpController.errorMessage ?? 'Verification failed')),
                      );
                    }
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Please enter OTP')),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Verify'),
              ),
            ],
          ),
        );
      },
    );
  }
}
