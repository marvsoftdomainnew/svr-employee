import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:svr_employe/viewmodels/lead_list_controller.dart';
import 'package:svr_employe/views/service%20veiw/dashboard/profile_screen.dart';
import '../../../Constants/app_colors.dart';
import '../../../viewmodels/service viewmodels/assigned_service_controller.dart';
import '../leads/leads_list.dart';
import 'accepted_screen.dart';
import 'complete_screen.dart';
import 'service_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<AssignedServiceController>(context, listen: false).fetchOrders();
      Provider.of<LeadListController>(context, listen: false).fetchLeads(); // ✅ yeh add kiya
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<AssignedServiceController>(context);
    final leadListController = Provider.of<LeadListController>(context);

    final allOrders = controller.orders;
    final allleads = leadListController.leads;
    final isLoading = controller.isLoading;
    final error = controller.errorMessage;

    final pendingCount = allleads
        .where((o) => o.status.toLowerCase() == 'active')
        .length;
    final processingCount = allOrders
        .where((o) => o.status?.toLowerCase() == 'processing')
        .length;
    final verifiedCount = allOrders
        .where((o) => o.status?.toLowerCase() == 'verified')
        .length;
    final completedCount = allOrders
        .where((o) => o.status?.toLowerCase() == 'completed')
        .length;

    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          "Dashboard",
          style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.black),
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
              icon: const Icon(Icons.person_outline, color: AppColors.black),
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
        top: false,
        bottom: true,
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  10,
                  kToolbarHeight + 50,
                  10,
                  30,
                ),
                child: Column(
                  children: [
                    if (error != null) ...[
                      Text(
                        error!,
                        style: const TextStyle(color: Colors.red, fontSize: 16),
                      ),
                      const SizedBox(height: 20),
                    ],

                    // ✅ Vertical list of cards
                    _buildStatusCard(
                      "Processing",
                      processingCount,
                      Icons.sync,
                      Colors.blue,
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => ServiceScreen()),
                        );
                      },
                    ),
                    const SizedBox(height: 20),

                    _buildStatusCard(
                      "Verified",
                      verifiedCount,
                      Icons.verified,
                      Colors.purple,
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => AcceptedScreen()),
                        );
                      },
                    ),
                    const SizedBox(height: 20),

                    _buildStatusCard(
                      "Completed",
                      completedCount,
                      Icons.check_circle,
                      Colors.green,
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => CompletedScreen()),
                        );
                      },
                    ),
                    const SizedBox(height: 20),

                    _buildStatusCard(
                      "Leads",
                      pendingCount,
                      Icons.leaderboard_sharp,
                      Colors.orange,
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => LeadsList()),
                        );
                      },
                    ),
                  ],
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
        padding: const EdgeInsets.all(20),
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
          ],
        ),
      ),
    );
  }


}
