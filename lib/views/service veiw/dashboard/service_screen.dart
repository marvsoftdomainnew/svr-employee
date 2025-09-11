import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../Constants/app_colors.dart';
import '../../../viewmodels/service viewmodels/assigned_service_controller.dart';
import '../../../widgets/product_service_card.dart';
import '../../product_sevice_detail_screen.dart';
import '../service types/service_detail_screen.dart';

class ServiceScreen extends StatefulWidget {
  const ServiceScreen({super.key});

  @override
  State<ServiceScreen> createState() => _ServiceScreenState();
}

class _ServiceScreenState extends State<ServiceScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => Provider.of<AssignedServiceController>(context, listen: false).fetchOrders(),
    );
  }

  String _formatDateTime(String? rawDate) {
    if (rawDate == null) return '';
    try {
      final date = DateTime.parse(rawDate);
      return DateFormat('MMM d, yyyy  h:mm a').format(date);
    } catch (e) {
      return rawDate;
    }
  }

  @override
  Widget build(BuildContext context) {
    final orderController = Provider.of<AssignedServiceController>(context);

    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Services",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: AppColors.lightPrimary,
        foregroundColor: AppColors.black,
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

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔹 Warranty Cards Section
              SizedBox(
                height: screenHeight * 0.31, // Responsive height
                width: screenWidth,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      child: Text(
                        "Product Services",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            WarrantyCard(
                              productName: "iPhone 15 Pro",
                              // productPrice: 129999.0,
                              warrantyStartDate: "10 Jan 2024",
                              lastServiceDate: "20 Aug 2024",
                              remainingServices: 2,
                              buttonText: "See Details",
                              onClaim: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => ProductServiceDetailScreen(
                                      productName: "iPhone 15 Pro",
                                      productPrice: 129999.0,
                                      warrantyStartDate: "10 Jan 2024",
                                      lastServiceDate: "20 Aug 2024",
                                      remainingServices: 2,
                                    ),
                                  ),
                                );
                              },
                            ),
                            const SizedBox(width: 12),
                            WarrantyCard(
                              productName: "MacBook Air M3",
                              // productPrice: 99999.0,
                              warrantyStartDate: "05 Feb 2024",
                              lastServiceDate: "15 Aug 2024",
                              remainingServices: 1,
                              buttonText: "See Details",
                              onClaim: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => ProductServiceDetailScreen(
                                      productName: "MacBook Air M3",
                                      productPrice: 99999.0,
                                      warrantyStartDate: "05 Feb 2024",
                                      lastServiceDate: "15 Aug 2024",
                                      remainingServices: 1,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const Divider(height: 1, thickness: 1),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Text(
                        "Active Services",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: processingOrders.length,
                        itemBuilder: (context, index) {
                          final service = processingOrders[index];
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => ServiceDetailScreen(
                                    service: service,
                                    otpFlow: true,
                                  ),
                                ),
                              );
                            },
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 16),
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: AppColors.primary.withOpacity(0.05),
                                border: Border.all(
                                  color: AppColors.primary.withOpacity(0.3),
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    service.service?.name ?? "No Service Name",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    service.service?.description ??
                                        "No description",
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Colors.black54,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    children: [
                                      Text(
                                        'Status: ${service.status ?? "N/A"}',
                                        style: const TextStyle(
                                          color: Colors.green,
                                        ),
                                      ),
                                      const Spacer(),
                                      Text(
                                        _formatDateTime(service.createdAt),
                                        style: const TextStyle(
                                          color: Colors.grey,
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
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
