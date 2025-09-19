import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../../Constants/app_colors.dart';
import '../../../models/response/service response/assigned_service_response.dart';
import '../../../viewmodels/service viewmodels/assigned_service_controller.dart';
import '../../../viewmodels/service viewmodels/verify_service_send_otp_controller.dart';
import '../../../viewmodels/service viewmodels/cart_spare_parts_controller.dart';
import '../../../viewmodels/service viewmodels/remove_cartitem_provider.dart';
import '../../../viewmodels/service viewmodels/update_quantity_controller.dart';
import '../../../widgets/extra_works_section.dart';
import '../../../widgets/otp_dialoge.dart';
import '../../../widgets/product_summery_dialoge.dart';
import '../../../widgets/spare_parts_bottom_sheet.dart';
import '../../../../constants/api_constants.dart';

class ServiceDetailScreen extends StatefulWidget {
  final Data service;
  final bool otpFlow;

  const ServiceDetailScreen({
    super.key,
    required this.service,
    this.otpFlow = false,
  });

  @override
  State<ServiceDetailScreen> createState() => _ServiceDetailScreenState();
}

class _ServiceDetailScreenState extends State<ServiceDetailScreen> {
  bool _showSpareParts = false;
  bool _showExtraWork = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<CartSparePartsController>(
        context,
        listen: false,
      ).fetchCartItems(widget.service.id ?? '', widget.service.userId ?? '');
    });
  }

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
    final user = widget.service.user;
    final orderController = Provider.of<AssignedServiceController>(
      context,
      listen: false,
    );
    final cartController = Provider.of<CartSparePartsController>(context);
    final updateController = Provider.of<UpdateCartQuantityController>(context);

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
                      widget.service.service?.name ?? "No Service Name",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildSectionContainer(
                      title: "Note",
                      child: Text(
                        widget.service.description ?? "No Description",
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildSectionContainer(
                      // title: "",
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Payment Mode: ${widget.service.payMode ?? 'N/A'}",
                            style: const TextStyle(fontSize: 16),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "Payment Status: ${widget.service.isPaymentDone == 1 ? 'Paid' : 'Pending'}",
                            style: TextStyle(
                              fontSize: 16,
                              color: widget.service.isPaymentDone == 1
                                  ? Colors.green
                                  : Colors.orange,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    const SizedBox(height: 24),
                    if (!widget.otpFlow) ...[
                      SwitchListTile(
                        title: const Text(
                          "Do you need Spare Parts?",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        value: _showSpareParts,
                        onChanged: (val) {
                          setState(() => _showSpareParts = val);
                          if (val) {
                            cartController.fetchCartItems(
                              widget.service.id ?? '',
                              widget.service.userId ?? '',
                            );
                            SparePartsBottomSheet.show(
                              context,
                              bookingId: widget.service.id ?? '',
                              userId: widget.service.userId ?? '',
                            ).whenComplete(() {
                              setState(() => _showSpareParts = false);
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 16),

                      // Cart Items
                      cartController.isLoading
                          ? const Center(child: CircularProgressIndicator())
                          : _buildCartItems(cartController, updateController),

                      const SizedBox(height: 16),

                      // Extra Work Switch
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
                    ],

                    const SizedBox(height: 24),
                    const Text(
                      "User Information",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildUserInfo(user),
                  ],
                ),
              ),
            ),
            _buildCompleteButton(orderController, cartController),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionContainer({String? title, required Widget child}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
          ],
          child,
        ],
      ),
    );
  }

  Widget _buildUserInfo(user) {
    return Container(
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
          Text("Created At: ${_formatDateTime(widget.service.createdAt)}"),
        ],
      ),
    );
  }

  Widget _buildCompleteButton(
    AssignedServiceController controller,
    CartSparePartsController cartController,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      child: ElevatedButton(
        onPressed: () async {
          if (widget.otpFlow) {
            final sendOtpController =
                Provider.of<VerifyServiceSendOtpController>(
                  context,
                  listen: false,
                );

            final success = await sendOtpController.sendOtp(
              widget.service.userId ?? '',
            );

            if (success) {
              Fluttertoast.showToast(
                msg: "OTP sent successfully",
                backgroundColor: AppColors.confirmGreen,
              );
              OtpDialog.show(
                context,
                orderId: widget.service.id ?? '',
                controller: controller,
                order: widget.service,
              );
            } else {
              Fluttertoast.showToast(
                msg:
                    sendOtpController.errorMessage ??
                    "Failed to send OTP. Try again.",
                backgroundColor: Colors.red,
              );
            }
          } else {
            final cartItems = cartController.getCart(widget.service.id ?? '');
            SummaryDialog.show(
              context,
              controller: controller,
              order: widget.service,
              showSpareParts: _showSpareParts,
              showExtraWork: _showExtraWork,
              cartItems: cartItems,
            );
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(widget.otpFlow ? "Verify" : "Complete", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),),
      ),
    );
  }

  Widget _buildCartItems(cartController, updateController) {
    final cartItems = cartController.getCart(widget.service.id ?? '');
    if (cartItems.isEmpty) {
      return const Text(
        "Your cart is empty",
        style: TextStyle(color: Colors.grey),
      );
    }

    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return SizedBox(
      height: 280,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: cartItems.length,
        itemBuilder: (context, index) {
          final item = cartItems[index];
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: _buildCartItem(item, updateController, width * 0.45, height),
          );
        },
      ),
    );
  }

  Widget _buildCartItem(
    item,
    UpdateCartQuantityController updateController,
    double cardWidth,
    double height,
  ) {
    final removeController = Provider.of<RemoveCartItemController>(context);

    return Container(
      width: cardWidth,
      margin: const EdgeInsets.symmetric(vertical: 2),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 2,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
              child: Image.network(
                item.product.thumbnail != null
                    ? "${ApiConstants.imageurl}/${item.product.thumbnail}"
                    : "https://media-ik.croma.com/prod/https://media.tatacroma.com/Croma%20Assets/Small%20Appliances/Water%20Purifier/Images/212088_0_xvadqo.png?tr=w-640",
                width: double.infinity,
                height: 140,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "₹${item.product.salePrice}",
                    style: const TextStyle(
                      color: Colors.orange,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _qtyButton(
                        icon: Icons.remove,
                        onTap: () async {
                          if (item.quantity > 1 &&
                              !updateController.isLoading) {
                            final oldQty = item.quantity;

                            // ✅ UI me turant update
                            item.quantity = oldQty - 1;
                            setState(() {});

                            // 🔹 API call
                            final success = await updateController
                                .updateQuantity(item.id, item.quantity);

                            // ❌ API fail → quantity wapas purani value
                            if (!success) {
                              item.quantity = oldQty;
                              setState(() {});
                              _showToast(updateController.responseMessage);
                            }
                          }
                        },
                      ),

                      // Quantity display
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          item.quantity.toString(),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      // Increase button
                      _qtyButton(
                        icon: Icons.add,
                        onTap: () async {
                          if (!updateController.isLoading) {
                            final oldQty = item.quantity;

                            // ✅ UI me turant update
                            item.quantity = oldQty + 1;
                            setState(() {});

                            // 🔹 API call
                            final success = await updateController
                                .updateQuantity(item.id, item.quantity);

                            // ❌ API fail → quantity wapas purani value
                            if (!success) {
                              item.quantity = oldQty;
                              setState(() {});
                              _showToast(updateController.responseMessage);
                            }
                          }
                        },
                      ),

                      IconButton(
                        icon: const Icon(
                          Icons.delete_outline,
                          color: Colors.redAccent,
                        ),
                        onPressed: () async {
                          final cartId = item.id; // <-- Cart item ka id
                          final success = await removeController.removeItem(
                            cartId,
                          );

                          if (success) {
                            // Cart ko refresh karo
                            await Provider.of<CartSparePartsController>(
                              context,
                              listen: false,
                            ).fetchCartItems(
                              widget.service.id ?? '',
                              widget.service.userId ?? '',
                            );

                            _showToast("Item removed", bg: Colors.redAccent);
                          } else {
                            _showToast(
                              removeController.responseMessage,
                              bg: Colors.orange,
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _qtyButton({required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.grey.shade200,
        ),
        padding: const EdgeInsets.all(2),
        child: Icon(icon, size: 20),
      ),
    );
  }
}
