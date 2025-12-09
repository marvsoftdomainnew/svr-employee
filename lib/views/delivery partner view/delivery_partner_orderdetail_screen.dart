import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:slide_to_act/slide_to_act.dart';

import '../../constants/app_colors.dart';
import '../../viewmodels/delivery viewmodels/assigned_delivery_details_controller.dart';
import '../../viewmodels/delivery viewmodels/send_deliveryotp_controller.dart';

import 'order_completion_screen.dart';

class OrderDetailsScreen extends StatefulWidget {
  final String orderId;

  const OrderDetailsScreen({super.key, required this.orderId});

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen>
    with SingleTickerProviderStateMixin {
  late DeliveryDetailsController _controller;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _setupAnimations();

    // Initialize controller and fetch details once the first frame is rendered.
    // We use listen: false here so it's safe inside initState.
    _controller = Provider.of<DeliveryDetailsController>(
      context,
      listen: false,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Only fetch if not already fetched to avoid duplicate calls.
      if (_controller.deliveryDetails == null && !_controller.isLoading) {
        _controller.fetchDeliveryDetails(widget.orderId);
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _setupAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 700),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _scaleAnimation = Tween<double>(begin: 0.96, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.fastOutSlowIn,
      ),
    );

    _animationController.forward();
  }

  @override
  Widget build(BuildContext context) {
    // Use Consumer in body so only that subtree rebuilds when the controller updates.
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      extendBodyBehindAppBar: true,
      appBar: _buildAppBar(),
      body: Consumer<DeliveryDetailsController>(
        builder: (context, controller, _) {
          return _buildBody(controller);
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: const Text(
        "Order Details",
        style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
      ),
      automaticallyImplyLeading: false,
      centerTitle: true,
      backgroundColor: Colors.transparent,
      elevation: 0,
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.primary, AppColors.primary.withOpacity(0.8)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
      ),
      leading: IconButton(
        icon: const Icon(LucideIcons.arrowLeft),
        onPressed: () => Navigator.pop(context),
      ),
    );
  }

  Widget _buildBody(DeliveryDetailsController controller) {
    // Show loading / error / empty states as before
    if (controller.isLoading) return _buildLoadingState();
    if (controller.errorMessage != null)
      return _buildErrorState(controller.errorMessage!);

    final details = controller.deliveryDetails;
    if (details?.data == null) return _buildEmptyState();

    // Keep the same visual animation but simplified
    return FadeTransition(
      opacity: _fadeAnimation,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: _buildContent(details!.data!),
      ),
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text(
            "Loading order details...",
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(String errorMessage) {
    return Center(
      child: Container(
        margin: const EdgeInsets.all(20),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.red.shade50,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.red.shade200),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.check_circle, size: 48, color: Colors.red.shade600),
            const SizedBox(height: 16),
            Text(
              "Something went wrong",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.red.shade800,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              errorMessage,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.red.shade600),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(LucideIcons.packageX, size: 64, color: Colors.grey),
          SizedBox(height: 16),
          Text(
            "No order details found",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(dynamic delivery) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(top: 100, left: 10, right: 10, bottom: 70),
      child: Column(
        children: [
          _buildStatusTimeline(delivery.status),
          const SizedBox(height: 24),
          _buildOrderInfoCard(delivery),
          const SizedBox(height: 24),
          _buildCustomerInfoCard(delivery.order.user),
          const SizedBox(height: 24),
          _buildPaymentCard(delivery.order.isPaymentDone),
          const SizedBox(height: 32),
          _buildActionSection(delivery),
        ],
      ),
    );
  }

  Widget _buildStatusTimeline(String status) {
    final steps = ['pending', 'picked', 'delivered'];
    final currentIndex = steps.indexOf(status);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Order Progress",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: List.generate(steps.length, (index) {
              final isCompleted = index <= currentIndex;
              final isActive = index == currentIndex;

              return Expanded(
                child: Row(
                  children: [
                    _buildTimelineStep(
                      isCompleted: isCompleted,
                      isActive: isActive,
                      title: steps[index].toUpperCase(),
                      icon: _getStatusIcon(steps[index]),
                    ),
                    if (index < steps.length - 1)
                      Expanded(
                        child: Container(
                          height: 2,
                          color: isCompleted
                              ? AppColors.primary
                              : Colors.grey.shade300,
                        ),
                      ),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildTimelineStep({
    required bool isCompleted,
    required bool isActive,
    required String title,
    required IconData icon,
  }) {
    return Column(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isCompleted ? AppColors.primary : Colors.grey.shade200,
            border: Border.all(
              color: isActive ? AppColors.primary : Colors.transparent,
              width: 3,
            ),
          ),
          child: Icon(
            icon,
            color: isCompleted ? Colors.white : Colors.grey.shade500,
            size: 20,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: isCompleted ? AppColors.primary : Colors.grey,
          ),
        ),
      ],
    );
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'pending':
        return LucideIcons.clock;
      case 'picked':
        return LucideIcons.truck;
      case 'delivered':
        return Icons.check_circle;
      default:
        return LucideIcons.package;
    }
  }

  Widget _buildOrderInfoCard(dynamic delivery) {
    return _buildInfoCard(
      title: "Order Information",
      icon: LucideIcons.package,
      children: [
        _buildInfoRow(
          // LucideIcons.hash,
          "Order No",
          delivery.order.orderNo ?? '',
        ),
        _buildInfoRow(
          // LucideIcons.calendar,
          "Delivery Date",
          delivery.deliveryDate ?? '',
        ),
        _buildInfoRow(
          // LucideIcons.mapPin,
          "Address",
          delivery.order.user.address ?? '',
        ),
      ],
    );
  }

  Widget _buildCustomerInfoCard(dynamic user) {
    return _buildInfoCard(
      title: "Customer Details",
      icon: LucideIcons.user,
      children: [
        _buildInfoRow(
          // LucideIcons.user,
         "Name", user.name ?? ''),
        _buildInfoRow(
          // LucideIcons.phone, 
          "Mobile", user.mobile ?? ''),
      ],
    );
  }

  Widget _buildPaymentCard(int isPaymentDone) {
    final isPaid = isPaymentDone == 1;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isPaid ? Colors.green.shade200 : Colors.red.shade200,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isPaid ? Colors.green.shade50 : Colors.red.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              isPaid ? LucideIcons.badgeCheck : Icons.check_circle,
              color: isPaid ? Colors.green.shade600 : Colors.red.shade600,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Payment Status",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                isPaid ? "Paid" : "Pending",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: isPaid ? Colors.green.shade600 : Colors.red.shade600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: AppColors.primary, size: 20),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoRow( String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Icon(icon, size: 18, color: Colors.grey.shade600),
          // const SizedBox(width: 12),
          Text(
            "$label: ",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade600,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionSection(dynamic delivery) {
    switch (delivery.status) {
      case "pending":
        return _buildSlideAction(
          color: Colors.blue,
          text: "Slide to Pick Order",
          icon: LucideIcons.truck,
          onSubmit: () => _updateStatus("picked"),
        );

      case "picked":
        return Consumer<SendDeliveryotpController>(
          builder: (context, otpController, _) {
            return _buildSlideAction(
              color: Colors.green,
              text: "Slide to Send OTP",
              icon: LucideIcons.smartphone,
              onSubmit: () => _handleSendOTP(otpController, delivery),
            );
          },
        );

      default:
        return _buildCompletedStatus();
    }
  }

Widget _buildSlideAction({
  required Color color,
  required String text,
  required IconData icon,
  required Future<void> Function() onSubmit,
}) {
  return Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(30),
      boxShadow: [
        BoxShadow(
          color: color.withOpacity(0.3),
          blurRadius: 12,
          offset: const Offset(0, 6),
        ),
      ],
    ),
    child: Builder(
      builder: (context) {
        final GlobalKey<SlideActionState> slideKey = GlobalKey();

        return SlideAction(
          key: slideKey,
          height: 60,
          outerColor: color,
          innerColor: Colors.white,
          elevation: 0,
          borderRadius: 30,
          sliderButtonIcon: Icon(icon, color: color, size: 20),
          text: text,
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
          onSubmit: () async {
            try {
              await onSubmit();
            } finally {
                if (mounted && slideKey.currentState != null) {
            slideKey.currentState!.reset();
          }
            }
          },
        );
      },
    ),
  );
}

  Widget _buildCompletedStatus() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.green.shade200),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.check_circle, color: Colors.green.shade600, size: 28),
          const SizedBox(width: 12),
          const Text(
            "Order Completed Successfully!",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.green,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _updateStatus(String newStatus) async {
    try {
      await _controller.updateDeliveryStatus(newStatus);
      _showSuccessSnackBar("Order marked as $newStatus");
    } catch (e) {
      _showErrorSnackBar("Failed to update status: ${e.toString()}");
    }
  }

  Future<void> _handleSendOTP(
    SendDeliveryotpController otpController,
    dynamic delivery,
  ) async {
    try {
      final success = await otpController.sendDeliveryOtp(
        delivery.order.user.id,
      );

      if (success) {
        _showSuccessSnackBar("OTP sent: ${otpController.otp}");
        _navigateToCompletion(delivery);
      } else {
        _showErrorSnackBar(
          "Failed to send OTP: ${otpController.errorMessage ?? 'unknown error'}",
        );
      }
    } catch (e) {
      _showErrorSnackBar("Error sending OTP: ${e.toString()}");
    }
  }

  void _navigateToCompletion(dynamic delivery) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => OrderCompletionScreen(order: delivery)),
    );
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 8),
            Flexible(child: Text(message)),
          ],
        ),
        backgroundColor: Colors.green.shade600,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 8),
            Flexible(child: Text(message)),
          ],
        ),
        backgroundColor: Colors.red.shade600,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
