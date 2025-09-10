import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../Constants/app_colors.dart';
import '../../viewmodels/order_controller.dart';
import '../../viewmodels/verify_otp_controller.dart';
import '../models/response/service_request_response.dart';
import '../viewmodels/cart_spare_parts_controller.dart';
import '../viewmodels/send_otp_controller.dart';
import '../viewmodels/spare_parts_controller.dart';
import '../widgets/extra_works_section.dart';
import '../widgets/product_summery_dialoge.dart';
import '../widgets/spare_parts_bottom_sheet.dart';

class ServiceDetailScreen extends StatefulWidget {
  final Data order;
  const ServiceDetailScreen({super.key, required this.order});

  @override
  State<ServiceDetailScreen> createState() => _ServiceDetailScreenState();
}

class _ServiceDetailScreenState extends State<ServiceDetailScreen> {
  bool _showSpareParts = false;
  bool _showExtraWork = false;

  String _formatDateTime(String? date) {
    if (date == null) return '';
    try {
      return DateFormat('MMM d, yyyy  h:mm a').format(DateTime.parse(date));
    } catch (_) {
      return date;
    }
  }

  void _showToast(String msg, {Color bg = Colors.black87}) {
    Fluttertoast.showToast(
      msg: msg,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: bg,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }
  @override
  Widget build(BuildContext context) {
    final user = widget.order.user;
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
                      widget.order.service?.name ?? "No Service Name",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    const SizedBox(height: 8),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        widget.order.description ?? "No Description",
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                    const SizedBox(height: 24),

                    SwitchListTile(
                      title: const Text(
                        "Do you need Spare Parts?",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      value: _showSpareParts,
                        onChanged: (val) {
                          setState(() => _showSpareParts = val);
                          if (val) {
                            Provider.of<CartSparePartsController>(context, listen: false).fetchCartItems();
                            SparePartsBottomSheet.show(
                              context,
                              bookingId: widget.order.id ?? '',
                              userId: widget.order.userId ?? '',
                            ).whenComplete(() {
                              setState(() => _showSpareParts = false);
                            });
                          }}
                    ),
                    const SizedBox(height: 16),

                    // 🔹 CART ITEMS
                    Consumer<CartSparePartsController>(
                      builder: (context, cartProvider, _) {
                        if (cartProvider.isLoading) {
                          return const Center(child: CircularProgressIndicator());
                        }

                        if (cartProvider.cartItems.isEmpty) {
                          return const Text(
                            "Your cart is empty",
                            style: TextStyle(color: Colors.grey),
                          );
                        }

                        // ✅ Properly display cart items without Expanded
                        return Column(
                          children: cartProvider.cartItems.map((item) {
                            return Card(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              margin: const EdgeInsets.symmetric(vertical: 6),
                              child: ListTile(
                                leading: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.network(
                                    item.product.thumbnail ?? "https://via.placeholder.com/80",
                                    width: 50,
                                    height: 50,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                title: Text(
                                  item.product.name,
                                  style: const TextStyle(fontWeight: FontWeight.bold),
                                ),
                                subtitle: Text(
                                  "₹${item.product.salePrice}",
                                  style: const TextStyle(color: Colors.green),
                                ),
                                trailing: Text(
                                  "x${item.quantity}",
                                  style: const TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
                            );
                          }).toList(),
                        );
                      },
                    ),

                    const SizedBox(height: 16),

                    SwitchListTile(
                      title: const Text(
                        "Do you need Extra Work?",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      value: _showExtraWork,
                      onChanged: (val) =>
                          setState(() => _showExtraWork = val),
                    ),
                    if (_showExtraWork) const ExtraWorkSection(),
                    const SizedBox(height: 24),

                    const Text(
                      "User Information",
                      style:
                      TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    const SizedBox(height: 16),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.lightPrimary.withOpacity(0.3),
                        border: Border.all(
                          color: AppColors.primary.withOpacity(0.3),
                        ),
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
                          Text(
                            "Created At: ${_formatDateTime(widget.order.createdAt)}",
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              child: ElevatedButton(
    onPressed: () {
    SummaryDialog.show(
    context,
    controller: controller,
    order: widget.order,
    showSpareParts: _showSpareParts,  // तुम्हारा bool state
    showExtraWork: _showExtraWork,    // तुम्हारा bool state
    );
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
