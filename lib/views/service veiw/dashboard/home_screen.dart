import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:svr_employe/views/service%20veiw/dashboard/profile_screen.dart';
import '../../../Constants/app_colors.dart';
import '../../../viewmodels/service viewmodels/assigned_service_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => Provider.of<AssignedServiceController>(context, listen: false).fetchOrders(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<AssignedServiceController>(context);

    final allOrders = controller.orders;
    final isLoading = controller.isLoading;
    final error = controller.errorMessage;

    final pendingCount = allOrders
        .where((o) => o.status?.toLowerCase() == 'pending')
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
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    if (error != null) ...[
                      Text(
                        error!,
                        style: const TextStyle(color: Colors.red, fontSize: 16),
                      ),
                      const SizedBox(height: 12),
                    ],
                    _buildStatusCard(
                      "Pending",
                      pendingCount,
                      Icons.hourglass_empty,
                      Colors.orange,
                    ),
                    const SizedBox(height: 12),
                    _buildStatusCard(
                      "Processing",
                      processingCount,
                      Icons.sync,
                      Colors.blue,
                    ),
                    const SizedBox(height: 12),
                    _buildStatusCard(
                      "Verified",
                      verifiedCount,
                      Icons.verified,
                      Colors.purple,
                    ),
                    const SizedBox(height: 12),
                    _buildStatusCard(
                      "Completed",
                      completedCount,
                      Icons.check_circle,
                      Colors.green,
                    ),
                  ],
                ),
              ),
      ),

      //
      // SafeArea(
      //   child: isLoading
      //       ? const Center(child: CircularProgressIndicator())
      //       : error != null
      //       ? Center(child: Text(error!))
      //       : Padding(
      //     padding: const EdgeInsets.all(16.0),
      //     child: Column(
      //       children: [
      //         _buildStatusCard("Pending", pendingCount, Icons.hourglass_empty, Colors.orange),
      //         const SizedBox(height: 12),
      //         _buildStatusCard("Processing", processingCount, Icons.sync, Colors.blue),
      //         const SizedBox(height: 12),
      //         _buildStatusCard("Verified", verifiedCount, Icons.verified, Colors.purple),
      //         const SizedBox(height: 12),
      //         _buildStatusCard("Completed", completedCount, Icons.check_circle, Colors.green),
      //       ],
      //     ),
      //   ),
      // ),
    );
  }

  Widget _buildStatusCard(String title, int count, IconData icon, Color color) {
    return Container(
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
    );
  }
}
