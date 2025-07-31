import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../Constants/app_colors.dart';
import '../../viewmodels/order_controller.dart';
import '../../viewmodels/verify_otp_controller.dart';
import '../models/response/service_request_response.dart';

class ServiceDetailScreen extends StatelessWidget {
  final Data order;

  const ServiceDetailScreen({super.key, required this.order});

  String _formatDateTime(String? date) {
    if (date == null) return '';
    try {
      return DateFormat('MMM d, yyyy  h:mm a').format(DateTime.parse(date));
    } catch (_) {
      return date;
    }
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
                const Text('OTP has been sent to your mobile number.'),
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
                      Navigator.of(context).pop(); // Close the detail screen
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

  @override
  Widget build(BuildContext context) {
    final user = order.user;
    final controller = Provider.of<OrderController>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Service Detail"),
        backgroundColor: AppColors.lightPrimary,
        foregroundColor: AppColors.black,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      order.service?.name ?? "No Service Name",
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                    const SizedBox(height: 8),

                    // 📝 Description Container
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        order.description ?? "No Description",
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),

                    const SizedBox(height: 24),
                    ExpandableSparePartsSection(), // ⬅️ Custom Widget
                    const SizedBox(height: 8),
                    const Text(
                      "User Information",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    const SizedBox(height: 16),

                    // 👤 User Info Container
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.lightPrimary.withOpacity(0.3),
                        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Name: ${user?.name ?? 'N/A'}"),
                          Text("Mobile: ${user?.mobile ?? 'N/A'}"),
                          Text("City: ${user?.city ?? 'N/A'}"),
                          Text("Address: ${user?.address ?? 'N/A'}"),
                          const SizedBox(height: 8),
                          Text("Created At: ${_formatDateTime(order.createdAt)}"),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ✅ Bottom Complete Button
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              child: ElevatedButton(
                onPressed: () {
                  _showOtpDialog(context, order.userId ?? '', controller, order);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text("Complete"),
              ),
            ),
          ],
        ),
      ),
    );
  }

}
class ExpandableSparePartsSection extends StatefulWidget {
  const ExpandableSparePartsSection({super.key});

  @override
  State<ExpandableSparePartsSection> createState() => _ExpandableSparePartsSectionState();
}

class _ExpandableSparePartsSectionState extends State<ExpandableSparePartsSection> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              _expanded = !_expanded;
            });
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Spare Parts",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              Icon(_expanded ? Icons.expand_less : Icons.expand_more),
            ],
          ),
        ),
        const SizedBox(height: 8),
        AnimatedCrossFade(
          firstChild: const SizedBox.shrink(),
          secondChild: Container(
            height: 250,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(12),
              color: Colors.grey.shade50,
            ),
            child: const SingleChildScrollView(
              child: SparePartsSection(),
            ),
          ),
          crossFadeState: _expanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
          duration: const Duration(milliseconds: 300),
        ),
      ],
    );
  }
}

class SparePartsSection extends StatefulWidget {
  const SparePartsSection({super.key});

  @override
  State<SparePartsSection> createState() => _SparePartsSectionState();
}

class _SparePartsSectionState extends State<SparePartsSection> {
  final List<SparePart> parts = [
    SparePart(name: "Filter", selected: false),
    SparePart(name: "Compressor", selected: false),
    SparePart(name: "Gas Pipe", selected: false),
    SparePart(name: "Filter", selected: false),
    SparePart(name: "Compressor", selected: false),
    SparePart(name: "Gas Pipe", selected: false),
    SparePart(name: "Filter", selected: false),
    SparePart(name: "Compressor", selected: false),
    SparePart(name: "Gas Pipe", selected: false),
    SparePart(name: "Filter", selected: false),
    SparePart(name: "Compressor", selected: false),
    SparePart(name: "Gas Pipe", selected: false),
    SparePart(name: "Filter", selected: false),
    SparePart(name: "Compressor", selected: false),
    SparePart(name: "Gas Pipe", selected: false),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: parts.map((part) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 0),
          child: Row(
            children: [
              // Checkbox
              Checkbox(
                value: part.selected,
                onChanged: (val) {
                  setState(() {
                    part.selected = val!;
                  });
                },
              ),

              // Part name
              Expanded(
                child: Text(
                  part.name,
                  style: const TextStyle(fontSize: 16),
                ),
              ),

              // Decrease button
              IconButton(
                icon: const Icon(Icons.remove_circle_outline),
                onPressed: part.quantity > 1
                    ? () {
                  setState(() {
                    part.quantity--;
                  });
                }
                    : null,
              ),

              // Quantity
              Text(
                part.quantity.toString(),
                style: const TextStyle(fontSize: 16),
              ),

              // Increase button
              IconButton(
                icon: const Icon(Icons.add_circle_outline),
                onPressed: () {
                  setState(() {
                    part.quantity++;
                  });
                },
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class SparePart {
  final String name;
  bool selected;
  int quantity;

  SparePart({
    required this.name,
    this.selected = false,
    this.quantity = 1,
  });
}
