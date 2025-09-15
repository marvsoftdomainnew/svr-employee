// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:qr_flutter/qr_flutter.dart';
// import 'package:svr_employe/Constants/app_colors.dart';
// import 'package:svr_employe/models/response/service response/assigned_service_response.dart';
// import 'package:svr_employe/models/response/service response/cart_spare_part_response.dart';
// import 'package:svr_employe/widgets/extra_works_section.dart';
// import 'package:svr_employe/widgets/payment_section.dart';
// import '../../../viewmodels/service viewmodels/complete_service_controller.dart';

// class BillingScreen extends StatelessWidget {
//   final Data billingData;
//   final List<CartItem> cartItems;

//   const BillingScreen({
//     super.key,
//     required this.billingData,
//     required this.cartItems,
//   });

//   String generateUPIQR(double amount) {
//     return "upi://pay?pa=yourupiid@upi&pn=YourName&am=$amount&cu=INR&tn=Service Payment";
//   }

//   @override
//   Widget build(BuildContext context) {
//     final extraWorks = ExtraWorkSectionState.extraWorks;

//     // ✅ Service amount (from API)
//     final serviceAmount = double.tryParse(billingData.amount ?? "0") ?? 0.0;

//     // ✅ Spare parts total (only paid ones)
//     final sparePartsAmount = cartItems.fold<double>(0.0, (sum, item) {
//       final price = double.tryParse(item.product.salePrice ?? "0") ?? 0.0;
//       return sum + (price > 0 ? price * item.quantity : 0.0);
//     });

//     // ✅ Final total according to payment status
//     double totalAmount;
//     if (billingData.isPaymentDone == 0) {
//       totalAmount = sparePartsAmount; // Service already paid → only spare parts
//     } else {
//       totalAmount =
//           serviceAmount + sparePartsAmount; // Pending → service + parts
//     }

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Billing Details"),
//         backgroundColor: AppColors.primary,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _buildSectionContainer(
//               title: "User Info",
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text("Name: ${billingData.user?.name ?? 'N/A'}"),
//                   Text("Mobile: ${billingData.user?.mobile ?? 'N/A'}"),
//                   Text("City: ${billingData.user?.city ?? 'N/A'}"),
//                   Text("Address: ${billingData.user?.address ?? 'N/A'}"),
//                   Text("Created At: ${billingData.createdAt ?? 'N/A'}"),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 16),

//             _buildSectionContainer(
//               title: "Service Info",
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text("Service: ${billingData.service?.name ?? 'N/A'}"),
//                   Text("Amount: ₹${billingData.amount ?? '0.00'}"),
//                   Text("Description: ${billingData.description ?? 'N/A'}"),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 16),

//             _buildSectionContainer(
//               title: "Payment Info",
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text("Payment Mode: ${billingData.payMode ?? 'N/A'}"),
//                   Text(
//                     "Payment Status: ${billingData.isPaymentDone == 0 ? 'Paid ✅' : 'Pending ⏳'}",
//                     style: TextStyle(
//                       fontWeight: FontWeight.w600,
//                       color: billingData.isPaymentDone == 1
//                           ? Colors.green
//                           : Colors.orange,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 16),

//             if (cartItems.isNotEmpty)
//               _buildSectionContainer(
//                 title: "Spare Parts",
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: cartItems.map((item) {
//                     final name = item.product.name ?? "Unnamed Item";
//                     final price =
//                         double.tryParse(item.product.salePrice ?? "0") ?? 0.0;
//                     final qty = item.quantity;
//                     final total = price * qty;

//                     return Padding(
//                       padding: const EdgeInsets.symmetric(vertical: 6),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Expanded(
//                             child: Text(
//                               "$name (x$qty)",
//                               style: const TextStyle(fontSize: 14),
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                           ),
//                           Text(
//                             price > 0 ? "₹${total.toStringAsFixed(2)}" : "Free",
//                             style: const TextStyle(
//                               fontWeight: FontWeight.w600,
//                               fontSize: 14,
//                             ),
//                           ),
//                         ],
//                       ),
//                     );
//                   }).toList(),
//                 ),
//               ),

//             const SizedBox(height: 16),

//             if (extraWorks.isNotEmpty)
//               _buildSectionContainer(
//                 title: "Extra Work",
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: extraWorks
//                       .map(
//                         (w) => Padding(
//                           padding: const EdgeInsets.symmetric(vertical: 4),
//                           child: Text("• $w"),
//                         ),
//                       )
//                       .toList(),
//                 ),
//               ),
//           ],
//         ),
//       ),

//       bottomNavigationBar: (totalAmount == 0)
//           ? SafeArea(
//               child: Padding(
//                 padding: const EdgeInsets.all(12),
//                 child: Consumer<CompleteServiceController>(
//                   builder: (context, controller, _) {
//                     return ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         minimumSize: const Size(double.infinity, 48),
//                         backgroundColor: AppColors.primary,
//                         foregroundColor: AppColors.white,
//                       ),
//                       onPressed: controller.isLoading
//                           ? null
//                           : () async {
//                               await controller.completeService(billingData.id!);

//                               if (controller.response != null &&
//                                   controller.response!.status) {
//                                 ScaffoldMessenger.of(context).showSnackBar(
//                                   SnackBar(
//                                     content: Text(controller.response!.message),
//                                   ),
//                                 );
//                                 Future.delayed(const Duration(seconds: 0), () {
//                                   Navigator.pushNamedAndRemoveUntil(
//                                     context,
//                                     '/dashboard',
//                                     (route) => false,
//                                   );
//                                 });
//                               } else {
//                                 ScaffoldMessenger.of(context).showSnackBar(
//                                   SnackBar(
//                                     content: Text(
//                                       controller.errorMessage ??
//                                           "Failed to complete service",
//                                     ),
//                                   ),
//                                 );
//                               }
//                             },
//                       child: controller.isLoading
//                           ? const CircularProgressIndicator(color: Colors.white)
//                           : const Text("Complete"),
//                     );
//                   },
//                 ),
//               ),
//             )
//           : (billingData.payMode?.toLowerCase() == "online")
//           ? SafeArea(
//               child: Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     const Text(
//                       "Scan to Pay",
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                     const SizedBox(height: 12),
//                     QrImageView(data: generateUPIQR(totalAmount), size: 220),
//                     const SizedBox(height: 12),
//                     Text("Amount: ₹$totalAmount"),
//                   ],
//                 ),
//               ),
//             )
//           : PaymentSection(
//               totalAmount: totalAmount,
//               originalTotal: totalAmount,
//               cartItems: cartItems,
//             ),

//       // ✅ Bottom Button
//       // bottomNavigationBar: (totalAmount == 0)
//       //     ? SafeArea(
//       //         child: Padding(
//       //           padding: const EdgeInsets.all(12),
//       //           child: Consumer<CompleteServiceController>(
//       //             builder: (context, controller, _) {
//       //               return ElevatedButton(
//       //                 style: ElevatedButton.styleFrom(
//       //                   minimumSize: const Size(double.infinity, 48),
//       //                   backgroundColor: AppColors.primary,
//       //                   foregroundColor: AppColors.white,
//       //                 ),
//       //                 onPressed: controller.isLoading
//       //                     ? null
//       //                     : () async {
//       //                         await controller.completeService(billingData.id!);

//       //                         if (controller.response != null &&
//       //                             controller.response!.status) {
//       //                           ScaffoldMessenger.of(context).showSnackBar(
//       //                             SnackBar(
//       //                               content: Text(controller.response!.message),
//       //                             ),
//       //                           );
//       //                           Future.delayed(const Duration(seconds: 0), () {
//       //                             Navigator.pushNamedAndRemoveUntil(
//       //                               context,
//       //                               '/dashboard',
//       //                               (route) =>
//       //                                   false,
//       //                             );
//       //                           });
//       //                         } else {
//       //                           ScaffoldMessenger.of(context).showSnackBar(
//       //                             SnackBar(
//       //                               content: Text(
//       //                                 controller.errorMessage ??
//       //                                     "Failed to complete service",
//       //                               ),
//       //                             ),
//       //                           );
//       //                         }
//       //                       },
//       //                 child: controller.isLoading
//       //                     ? const CircularProgressIndicator(color: Colors.white)
//       //                     : const Text("Complete"),
//       //               );
//       //             },
//       //           ),
//       //         ),
//       //       )
//       //     : PaymentSection(
//       //         totalAmount: totalAmount,
//       //         originalTotal: totalAmount,
//       //         cartItems: cartItems,
//       //       ),
//     );
//   }

//   Widget _buildSectionContainer({
//     required String title,
//     required Widget child,
//   }) {
//     return Container(
//       width: double.infinity,
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.2),
//             spreadRadius: 2,
//             blurRadius: 6,
//             offset: const Offset(0, 3),
//           ),
//         ],
//       ),
//       padding: const EdgeInsets.all(14),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             title,
//             style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
//           ),
//           const SizedBox(height: 8),
//           child,
//         ],
//       ),
//     );
//   }
// }
