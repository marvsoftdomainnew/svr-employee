// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:qr_flutter/qr_flutter.dart';

// import '../../Constants/app_colors.dart';
// import '../../models/response/service response/cart_spare_part_response.dart';
// import '../../viewmodels/service viewmodels/complete_service_controller.dart';
// import '../../viewmodels/service viewmodels/service_placeorder_controller.dart';
// import '../../models/request/service request/service_placeorder_request.dart';

// class PaymentSection extends StatefulWidget {
//   final double totalAmount;
//   final double originalTotal;
//   final List<CartItem> cartItems;
//   final String userId;
//   final String serviceId;

//   const PaymentSection({
//     super.key,
//     required this.totalAmount,
//     required this.originalTotal,
//     required this.cartItems,
//     required this.userId,
//     required this.serviceId,
//   });

//   @override
//   State<PaymentSection> createState() => _PaymentSectionState();
// }

// class _PaymentSectionState extends State<PaymentSection> {
//   String selectedMode = "cash";

//   String _generateUPIQR(double amount) {
//     return "upi://pay"
//         "?pa=9454310605-2@ybl"
//         "&pn=YourBusinessName"
//         "&am=$amount"
//         "&cu=INR"
//         "&tn=Service+Payment";
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Consumer2<ServicePlaceOrderController, CompleteServiceController>(
//       builder: (context, placeOrderController, completeController, _) {
//         bool isLoading =
//             placeOrderController.isLoading || completeController.isLoading;

//         return SafeArea(
//           child: Container(
//             padding: const EdgeInsets.all(12),
//             decoration: const BoxDecoration(
//               color: Colors.white,
//               boxShadow: [BoxShadow(blurRadius: 4, color: Colors.black12)],
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Container(
//                   padding: const EdgeInsets.all(4),
//                   decoration: BoxDecoration(
//                     color: Colors.grey.shade200,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Row(
//                     children: [
//                       _paymentOption("Pay on Delivery", "cash"),
//                       _paymentOption(
//                         "Online Payment",
//                         "online",
//                       ), // ✅ हमेशा दिखेगा
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 10),

//                 // 🔹 Total + Button
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           "₹${widget.totalAmount.toStringAsFixed(2)}",
//                           style: const TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         Text(
//                           "₹${widget.originalTotal.toStringAsFixed(2)}",
//                           style: const TextStyle(
//                             fontSize: 12,
//                             decoration: TextDecoration.lineThrough,
//                             color: Colors.grey,
//                           ),
//                         ),
//                       ],
//                     ),
//                     ElevatedButton(
//                       onPressed: isLoading
//                           ? null
//                           : () async {
//                               if (widget.cartItems.isEmpty) {
//                                 await completeController.completeService(
//                                   widget.serviceId,
//                                 );

//                                 if (completeController.response?.status ==
//                                     true) {
//                                   ScaffoldMessenger.of(context).showSnackBar(
//                                     SnackBar(
//                                       content: Text(
//                                         completeController.response!.message,
//                                       ),
//                                     ),
//                                   );
//                                   Navigator.pushNamedAndRemoveUntil(
//                                     context,
//                                     '/dashboard',
//                                     (route) => false,
//                                   );
//                                 } else {
//                                   ScaffoldMessenger.of(context).showSnackBar(
//                                     SnackBar(
//                                       content: Text(
//                                         completeController.errorMessage ??
//                                             "Service completion failed",
//                                       ),
//                                     ),
//                                   );
//                                 }
//                               } else {
//                                 await placeOrderController.placeOrder(
//                                   ServicePlaceorderRequest(
//                                     paymentMode: selectedMode,
//                                     userId: widget.userId,
//                                   ),
//                                   widget.serviceId,
//                                 );

//                                 if (placeOrderController.response?.status ==
//                                     true) {
//                                   await completeController.completeService(
//                                     widget.serviceId,
//                                   );

//                                   if (completeController.response?.status ==
//                                       true) {
//                                     ScaffoldMessenger.of(context).showSnackBar(
//                                       const SnackBar(
//                                         content: Text(
//                                           "Order placed & Service completed ✅",
//                                         ),
//                                       ),
//                                     );
//                                     Navigator.pushNamedAndRemoveUntil(
//                                       context,
//                                       '/dashboard',
//                                       (route) => false,
//                                     );
//                                   } else {
//                                     ScaffoldMessenger.of(context).showSnackBar(
//                                       const SnackBar(
//                                         content: Text(
//                                           "Order placed, but service failed ❌",
//                                         ),
//                                       ),
//                                     );
//                                   }
//                                 } else {
//                                   ScaffoldMessenger.of(context).showSnackBar(
//                                     SnackBar(
//                                       content: Text(
//                                         placeOrderController.errorMessage ??
//                                             "Order failed ❌",
//                                       ),
//                                     ),
//                                   );
//                                 }
//                               }
//                             },

//                       child: isLoading
//                           ? const CircularProgressIndicator(color: Colors.white)
//                           : Text(
//                               selectedMode == "online"
//                                   ? "Pay Now"
//                                   : "Place Order",
//                             ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _paymentOption(String label, String mode) {
//     final bool isSelected = selectedMode == mode;
//     return Expanded(
//       child: GestureDetector(
//         onTap: () {
//           setState(() => selectedMode = mode);

//           showDialog(
//             context: context,
//             builder: (_) => AlertDialog(
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               title: const Text("Scan to Pay"),
//               content: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   QrImageView(
//                     data: _generateUPIQR(
//                       double.parse(widget.totalAmount.toStringAsFixed(2)),
//                     ),
//                     size: 220,
//                   ),
//                   const SizedBox(height: 12),
//                   Text(
//                     "Amount: ₹${widget.totalAmount.toStringAsFixed(2)}",
//                     style: const TextStyle(
//                       fontWeight: FontWeight.bold,
//                       fontSize: 16,
//                     ),
//                   ),
//                 ],
//               ),
//               actions: [
//                 TextButton(
//                   onPressed: () => Navigator.pop(context),
//                   child: const Text("Close"),
//                 ),
//               ],
//             ),
//           );
//         },

//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 250),
//           padding: const EdgeInsets.symmetric(vertical: 12),
//           decoration: BoxDecoration(
//             color: isSelected ? AppColors.primary : Colors.transparent,
//             borderRadius: BorderRadius.circular(10),
//           ),
//           child: Center(
//             child: Text(
//               label,
//               style: TextStyle(
//                 color: isSelected ? Colors.white : Colors.black87,
//                 fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../Constants/app_colors.dart';
import '../../models/response/service response/cart_spare_part_response.dart';
import '../../viewmodels/service viewmodels/complete_service_controller.dart';
import '../../viewmodels/service viewmodels/service_placeorder_controller.dart';
import '../../models/request/service request/service_placeorder_request.dart';
import '../viewmodels/paymentgateway_provider.dart';

class PaymentSection extends StatefulWidget {
  final double totalAmount;
  final double originalTotal;
  final List<CartItem> cartItems;
  final String userId;
  final String serviceId;

  const PaymentSection({
    super.key,
    required this.totalAmount,
    required this.originalTotal,
    required this.cartItems,
    required this.userId,
    required this.serviceId,
  });

  @override
  State<PaymentSection> createState() => _PaymentSectionState();
}

class _PaymentSectionState extends State<PaymentSection> {
  String selectedMode = "cash";

  /// Call this after payment success OR COD
  Future<void> _callPlaceOrderAndCompleteService({String mode = "cash"}) async {
    final placeOrderController =
        Provider.of<ServicePlaceOrderController>(context, listen: false);
    final completeController =
        Provider.of<CompleteServiceController>(context, listen: false);

    if (widget.cartItems.isNotEmpty) {
      await placeOrderController.placeOrder(
        ServicePlaceorderRequest(
          paymentMode: mode,
          userId: widget.userId,
        ),
        widget.serviceId,
      );

      if (placeOrderController.response?.status == true) {
        await completeController.completeService(widget.serviceId);

        if (completeController.response?.status == true) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Order placed & Service completed ✅")),
          );
          Navigator.pushNamedAndRemoveUntil(context, '/dashboard', (route) => false);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Order placed, but service failed ❌")),
          );
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(placeOrderController.errorMessage ?? "Order failed ❌")),
        );
      }
    } else {
      // Cart is empty → just complete service
      await completeController.completeService(widget.serviceId);

      if (completeController.response?.status == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(completeController.response!.message)),
        );
        Navigator.pushNamedAndRemoveUntil(context, '/dashboard', (route) => false);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(completeController.errorMessage ?? "Service completion failed")),
        );
      }
    }
  }

  void _openRazorpayCheckout() {
    final paymentProvider = PaymentProvider();
    paymentProvider.openCheckout(
      amount: widget.totalAmount,
      name: "YourBusinessName",
      contact: widget.userId,
      email: "user@example.com",
      razorpayKey: "rzp_test_abxlaqxeELQipK",
      onPaymentSuccess: (paymentId, orderId, signature) async {
        // ✅ After successful online payment, call the same API flow
        await _callPlaceOrderAndCompleteService(mode: "online");
        paymentProvider.disposeRazorpay();
      },
      onPaymentFailure: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Payment failed ❌")),
        );
        paymentProvider.disposeRazorpay();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<ServicePlaceOrderController, CompleteServiceController>(
      builder: (context, placeOrderController, completeController, _) {
        bool isLoading =
            placeOrderController.isLoading || completeController.isLoading;

        return SafeArea(
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(blurRadius: 4, color: Colors.black12)],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      _paymentOption("Pay on Delivery", "cash"),
                      _paymentOption("Online Payment", "online"),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "₹${widget.totalAmount.toStringAsFixed(2)}",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "₹${widget.originalTotal.toStringAsFixed(2)}",
                          style: const TextStyle(
                            fontSize: 12,
                            decoration: TextDecoration.lineThrough,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: isLoading
                          ? null
                          : () async {
                              if (selectedMode == "online") {
                                _openRazorpayCheckout();
                              } else {
                                await _callPlaceOrderAndCompleteService(mode: "cash");
                              }
                            },
                      child: isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : Text(selectedMode == "online" ? "Pay Now" : "Place Order"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _paymentOption(String label, String mode) {
    final bool isSelected = selectedMode == mode;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedMode = mode),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black87,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
