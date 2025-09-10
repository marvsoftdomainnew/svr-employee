import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../Constants/app_colors.dart';
import '../../viewmodels/delivery viewmodels/assigned_delivery_controller.dart';
import '../service veiw/dashboard/profile_screen.dart';
import 'delivery_partner_orderdetail_screen.dart';

class DeliveryPartnerHomeScreen extends StatefulWidget {
  const DeliveryPartnerHomeScreen({super.key});

  @override
  State<DeliveryPartnerHomeScreen> createState() =>
      _DeliveryPartnerHomeScreenState();
}

class _DeliveryPartnerHomeScreenState extends State<DeliveryPartnerHomeScreen> {
  String selectedTab = "pending"; // default selected

  @override
  void initState() {
    super.initState();
    // Fetch deliveries from API when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AssignedDeliveryController>(
        context,
        listen: false,
      ).fetchAssignedDeliveries();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AssignedDeliveryController>(
      builder: (context, controller, child) {
        final filteredDeliveries = controller.deliveries
            .where((d) => d.status == selectedTab)
            .toList();

        // Count for cards
        final pendingCount = controller.deliveries
            .where((d) => d.status == "pending")
            .length;
        final pickedCount = controller.deliveries
            .where((d) => d.status == "picked")
            .length;

        return Scaffold(
          appBar: AppBar(
            title: const Text(
              "Dashboard",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.black,
              ),
            ),
            backgroundColor: AppColors.lightPrimary,
            foregroundColor: Colors.white,
            automaticallyImplyLeading: false,
            elevation: 4,
            actions: [
              Container(
                margin: const EdgeInsets.only(right: 16),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.25),
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: const Icon(
                    Icons.person_outline,
                    color: AppColors.black,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ProfileScreen()),
                    );
                  },
                ),
              ),
            ],
          ),
          body: SafeArea(
            child: controller.isLoading
                ? const Center(child: CircularProgressIndicator())
                : controller.errorMessage != null
                ? Center(child: Text(controller.errorMessage!))
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: _countCard(
                                "Pending Orders",
                                pendingCount,
                                Colors.orange,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: _countCard(
                                "Picked Orders",
                                pickedCount,
                                Colors.blue,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // const SizedBox(height: 16),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          children: [
                            _tabOption("Pending", "pending"),
                            const SizedBox(width: 12),
                            _tabOption("Picked", "picked"),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      Expanded(
                        child: filteredDeliveries.isEmpty
                            ? const Center(child: Text("No orders available"))
                            : ListView.builder(
                                padding: EdgeInsets.zero,
                                itemCount: filteredDeliveries.length,
                                itemBuilder: (context, index) {
                                  final order = filteredDeliveries[index];
                                  final isPending = order.status == "pending";

                                  return Card(
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 8,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    elevation: 3,
                                    child: ListTile(
                                      // leading: CircleAvatar(
                                      //   backgroundColor: isPending
                                      //       ? Colors.orange.shade100
                                      //       : Colors.blue.shade100,
                                      //   child: Icon(
                                      //     Icons.shopping_bag,
                                      //     color: isPending
                                      //         ? Colors.orange
                                      //         : Colors.blue,
                                      //   ),
                                      // ),
                                      title: Text(
                                       "${order.order!.orderNo}",
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      subtitle: Text(
                                        "Payment: ${order.order?.payMode}\nDelivery Date: ${order.deliveryDate}",
                                      ),

                                      trailing: Text(
                                        isPending ? "Pending" : "Picked",
                                        style: TextStyle(
                                          color: isPending
                                              ? Colors.orange
                                              : Colors.blue,
                                              fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),

                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) => OrderDetailsScreen(
                                              order: order,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  );
                                },
                              ),
                      ),
                    ],
                  ),
          ),
        );
      },
    );
  }

  Widget _tabOption(String label, String mode) {
    final isSelected = selectedTab == mode;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedTab = mode;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? Colors.blue : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.blue),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.blue,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _countCard(String title, int count, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(
            "$count",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            style: TextStyle(
              fontSize: 14,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
