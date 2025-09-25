import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../Constants/app_colors.dart';
import '../../viewmodels/delivery viewmodels/assigned_delivery_controller.dart';
import '../../viewmodels/lead_list_controller.dart';
import '../service veiw/dashboard/profile_screen.dart';
import '../service veiw/leads/leads_list.dart';
import 'delivery_partner_orderdetail_screen.dart';
// Ensure correct path to LeadsList screen

class DeliveryPartnerHomeScreen extends StatefulWidget {
  const DeliveryPartnerHomeScreen({super.key});

  @override
  State<DeliveryPartnerHomeScreen> createState() =>
      _DeliveryPartnerHomeScreenState();
}

class _DeliveryPartnerHomeScreenState extends State<DeliveryPartnerHomeScreen> {
  String selectedTab = "pending";

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AssignedDeliveryController>(
        context,
        listen: false,
      ).fetchAssignedDeliveries();
      Provider.of<LeadListController>(
        context,
        listen: false,
      ).fetchLeads(); // Optional: Only if needed
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<AssignedDeliveryController, LeadListController>(
      builder: (context, controller, leadListController, child) {
      // Custom tab filtering based on pickup_at & delivered_at
List deliveriesForTab(String tab) {
  return controller.deliveries.where((d) {
    final hasPickup = d.pickupAt != null;
    final hasDelivered = d.deliveredAt != null;

    if (tab == "pending") {
      // Pending = no pickup, no delivery
      return !hasPickup && !hasDelivered;
    } else if (tab == "picked") {
      // Picked = pickup done but not yet delivered
      return hasPickup && !hasDelivered;
    } else if (tab == "completed") {
      // Completed = both pickup and delivery done
      return hasPickup && hasDelivered;
    }
    return false;
  }).toList();
}

final filteredDeliveries = deliveriesForTab(selectedTab);

final pendingCount = deliveriesForTab("pending").length;
final pickedCount = deliveriesForTab("picked").length;
// final completedCount = deliveriesForTab("completed").length;

        final leadCount = leadListController.leads
            .where((o) => o.status.toLowerCase() == 'active')
            .length;

        // final pendingCount = controller.deliveries
        //     .where((d) => d.status == "pending")
        //     .length;
        // final pickedCount = controller.deliveries
        //     .where((d) => d.status == "picked")
        //     .length;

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
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14.0,
                          vertical: 16,
                        ),
                        child: _buildStatusCard(
                          "Leads",
                          leadCount,
                          Icons.leaderboard_sharp,
                          Colors.orange,
                          () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => LeadsList()),
                            );
                          },
                        ),
                      ),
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
                                      title: Text(
                                        "${order.order?.orderNo}",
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
                                              orderId: order.id,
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

  Widget _buildStatusCard(
    String title,
    int count,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.only(left: 10, top: 7, bottom: 7, right: 0),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: color.withOpacity(0.2),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ),
            Text(
              count.toString(),
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(width: 14),
            IconButton(
              icon: Icon(
                Icons.arrow_forward_ios_rounded,
                color: color,
                size: 20,
              ),
              onPressed: onTap, // same action as card tap
            ),
          ],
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
        border: Border.all(color: color.withOpacity(0.3)),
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
