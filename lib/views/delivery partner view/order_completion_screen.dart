// import 'package:flutter/material.dart';
// import 'package:lucide_icons_flutter/lucide_icons.dart';
// import 'package:provider/provider.dart';
// import 'package:slide_to_act/slide_to_act.dart';
// import '../../Constants/app_colors.dart';
// import '../../models/request/delivery request/delivery_compelition_request.dart';
// import '../../models/response/delivery reponse/assigned_delivery_details_response.dart';
// import '../../viewmodels/delivery viewmodels/delivery_compelition_controller.dart';
// import 'warenty_form.dart';
// // show AssignedDeliveryDetailData;

// class OrderCompletionScreen extends StatefulWidget {
//   final AssignedDeliveryDetailData order;
//   const OrderCompletionScreen({super.key, required this.order});

//   @override
//   State<OrderCompletionScreen> createState() => _OrderCompletionScreenState();
// }

// class _OrderCompletionScreenState extends State<OrderCompletionScreen> {
//   String? selectedPayment; // Cash or Online
//   final TextEditingController _otpController = TextEditingController();

//   Future<void> _showOtpDialog(String deliveryId, String mobile) async {
//     final controller = Provider.of<DeliveryCompletionController>(
//       context,
//       listen: false,
//     );

//     return showDialog(
//       context: context,
//       barrierDismissible: false, // user must enter OTP or cancel
//       builder: (context) {
//         return AlertDialog(
//           title: const Text("Enter OTP"),
//           content: TextField(
//             controller: _otpController,
//             keyboardType: TextInputType.number,
//             maxLength: 6,
//             decoration: const InputDecoration(
//               hintText: "Enter OTP sent to user",
//             ),
//           ),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.pop(context); // cancel
//               },
//               child: const Text("Cancel"),
//             ),
//             ElevatedButton(
//               onPressed: () async {
//                 if (_otpController.text.length == 6) {
//                   final request = DeliveryCompelitionRequest(
//                     mobile: mobile,
//                     otp: _otpController.text,
//                   );

//                   bool success = await controller.completeDelivery(
//                     deliveryId,
//                     request,
//                   );

//                   Navigator.pop(context); // close dialog

//                   if (success) {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(
//                         content: Text(
//                           controller.response?.message ??
//                               "✅ Delivery Completed",
//                         ),
//                       ),
//                     );
//                     print("error $success");
//                     Navigator.pushReplacement(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => WarrantyFormScreen(order: widget.order),
//                         // 👆 order object pass karo jo aapke paas ho
//                       ),
//                     );
//                   } else {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(
//                         content: Text(
//                           controller.errorMessage ??
//                               "❌ Failed to complete delivery",
//                         ),
//                       ),
//                     );
//                   }
//                 } else {
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     const SnackBar(content: Text("Please enter valid OTP")),
//                   );
//                 }
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: AppColors.primary,
//                 foregroundColor: AppColors.white,
//               ),
//               child: controller.isLoading
//                   ? const SizedBox(
//                       height: 20,
//                       width: 20,
//                       child: CircularProgressIndicator(
//                         color: Colors.white,
//                         strokeWidth: 2,
//                       ),
//                     )
//                   : const Text("Confirm"),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final order = widget.order;

//     return Scaffold(
//       backgroundColor: const Color(0xfff5f6fa),
//       appBar: AppBar(
//         title: const Text("Complete Order"),
//         centerTitle: true,
//         elevation: 0,
//         backgroundColor: AppColors.primary,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(20),
//                 gradient: LinearGradient(
//                   colors: [Colors.white.withOpacity(0.9), Colors.white],
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.08),
//                     blurRadius: 10,
//                     offset: const Offset(0, 5),
//                   ),
//                 ],
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       const Icon(LucideIcons.package, color: Colors.deepPurple),
//                       const SizedBox(width: 10),
//                       Expanded(
//                         child: Text(
//                           "Order No: ${order.order.orderNo}",
//                           style: const TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const Divider(height: 20),
//                   Row(
//                     children: [
//                       const Icon(LucideIcons.creditCard, color: Colors.blue),
//                       const SizedBox(width: 10),
//                       Text("Amount: ₹${order.order.amount}"),
//                     ],
//                   ),
//                   const SizedBox(height: 10),
//                   Row(
//                     children: [
//                       const Icon(LucideIcons.calendar, color: Colors.teal),
//                       const SizedBox(width: 10),
//                       Text("Delivery Date: ${order.deliveryDate}"),
//                     ],
//                   ),
//                   const SizedBox(height: 10),
//                   Row(
//                     children: [
//                       const Icon(LucideIcons.info, color: Colors.orange),
//                       const SizedBox(width: 10),
//                       Text("Order Status: ${order.order.status}"),
//                     ],
//                   ),
//                   const SizedBox(height: 10),
//                   Row(
//                     children: [
//                       Icon(
//                         order.order.isPaymentDone == 1
//                             ? LucideIcons.badgeCheck
//                             : Icons.error,
//                         color: order.order.isPaymentDone == 1
//                             ? Colors.green
//                             : Colors.red,
//                       ),
//                       const SizedBox(width: 10),
//                       Text(
//                         "Payment Status: ${order.order.isPaymentDone == 1 ? "Paid" : "Pending"}",
//                         style: TextStyle(
//                           fontWeight: FontWeight.w600,
//                           color: order.order.isPaymentDone == 1
//                               ? Colors.green
//                               : Colors.red,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 40),

//             if (order.order.isPaymentDone == 1) ...[
//               Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   color: Colors.green.shade100,
//                   borderRadius: BorderRadius.circular(100),
//                 ),
//                 child: const Center(
//                   child: Text(
//                     "Already Paid",
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.green,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//             const SizedBox(height: 30),

//             if (order.order.isPaymentDone != 1) ...[
//               const Text(
//                 "Select Payment Method",
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//               ),
//               const SizedBox(height: 12),
//               Row(
//                 children: [
//                   Expanded(
//                     child: GestureDetector(
//                       onTap: () {
//                         setState(() => selectedPayment = "Cash");
//                       },
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(vertical: 14),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(12),
//                           color: selectedPayment == "Cash"
//                               ? Colors.blue
//                               : Colors.grey.shade200,
//                         ),
//                         child: Center(
//                           child: Text(
//                             "Cash",
//                             style: TextStyle(
//                               color: selectedPayment == "Cash"
//                                   ? Colors.white
//                                   : Colors.black,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: GestureDetector(
//                       onTap: () {
//                         setState(() => selectedPayment = "Online");
//                       },
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(vertical: 14),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(12),
//                           color: selectedPayment == "Online"
//                               ? Colors.blue
//                               : Colors.grey.shade200,
//                         ),
//                         child: Center(
//                           child: Text(
//                             "Online",
//                             style: TextStyle(
//                               color: selectedPayment == "Online"
//                                   ? Colors.white
//                                   : Colors.black,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 40),
//             ],

//             Builder(
//               builder: (context) {
//                 final GlobalKey<SlideActionState> _key = GlobalKey();
//                 return SlideAction(
//                   key: _key,
//                   outerColor: Colors.green,
//                   innerColor: Colors.white,
//                   elevation: 8,
//                   borderRadius: 100,
//                   text: "Slide to Confirm",
//                   textStyle: const TextStyle(
//                     color: Colors.white,
//                     fontWeight: FontWeight.bold,
//                   ),
//                   onSubmit: () async {
//                     if (order.order.isPaymentDone != 1 &&
//                         selectedPayment == null) {
//                       _key.currentState?.reset();
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         const SnackBar(
//                           content: Text(
//                             "Please select payment method first",
//                           ),
//                         ),
//                       );
//                       return;
//                     }

//                     await _showOtpDialog(order.id, order.order.user.mobile);

//                     _key.currentState?.reset();
//                   },
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:slide_to_act/slide_to_act.dart';

import '../../Constants/app_colors.dart';
import '../../models/request/delivery request/delivery_compelition_request.dart';
import '../../models/response/delivery reponse/assigned_delivery_details_response.dart';
import '../../viewmodels/delivery viewmodels/delivery_compelition_controller.dart';
import '../../viewmodels/paymentgateway_provider.dart';
import 'warenty_form.dart';

class OrderCompletionScreen extends StatefulWidget {
  final AssignedDeliveryDetailData order;
  const OrderCompletionScreen({super.key, required this.order});

  @override
  State<OrderCompletionScreen> createState() => _OrderCompletionScreenState();
}

class _OrderCompletionScreenState extends State<OrderCompletionScreen> {
  String? selectedPayment; // Cash or Online
  final TextEditingController _otpController = TextEditingController();

  // 🔹 UPI QR Generator
  String _generateUPIQR(double amount) {
    return "upi://pay"
        "?pa=9454310605-2@ybl"
        "&pn=YourBusinessName"
        "&am=$amount"
        "&cu=INR"
        "&tn=Service+Payment";
  }

  Future<void> _showOtpDialog(String deliveryId, String mobile) async {
    final controller = Provider.of<DeliveryCompletionController>(
      context,
      listen: false,
    );

    return showDialog(
      context: context,
      barrierDismissible: false, // user must enter OTP or cancel
      builder: (context) {
        return AlertDialog(
          title: const Text("Enter OTP"),
          content: TextField(
            controller: _otpController,
            keyboardType: TextInputType.number,
            maxLength: 6,
            decoration: const InputDecoration(
              hintText: "Enter OTP sent to user",
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // cancel
              },
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () async {
                if (_otpController.text.length == 6) {
                  final request = DeliveryCompelitionRequest(
                    mobile: mobile,
                    otp: _otpController.text,
                  );

                  bool success = await controller.completeDelivery(
                    deliveryId,
                    request,
                  );

                  Navigator.pop(context); // close dialog

                  if (success) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          controller.response?.message ??
                              "✅ Delivery Completed",
                        ),
                      ),
                    );
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            WarrantyFormScreen(order: widget.order),
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          controller.errorMessage ??
                              "❌ Failed to complete delivery",
                        ),
                      ),
                    );
                  }
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Please enter valid OTP")),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.white,
              ),
              child: controller.isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : const Text("Confirm"),
            ),
          ],
        );
      },
    );
  }

  // Inside _OrderCompletionScreenState

  Future<void> _handlePaymentAndOTP() async {
    final order = widget.order;

    if (selectedPayment == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select a payment method first")),
      );
      return;
    }

    if (selectedPayment == "Cash") {
      // COD → directly show OTP dialog
      await _showOtpDialog(order.id, order.order.user.mobile);
    } else if (selectedPayment == "Online") {
      // Online → open Razorpay
      final paymentProvider = PaymentProvider();
      paymentProvider.openCheckout(
        amount: double.parse(order.order.amount ?? "0"),
        name: "YourBusinessName",
        contact: order.order.user.mobile,
        email: order.order.user.email ?? "user@example.com",
        razorpayKey: "rzp_test_abxlaqxeELQipK",
        onPaymentSuccess: (paymentId, orderId, signature) async {
          // ✅ Only show OTP after successful payment
          await _showOtpDialog(order.id, order.order.user.mobile);
          paymentProvider.disposeRazorpay();
        },
        onPaymentFailure: () {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text("Payment failed ❌")));
          paymentProvider.disposeRazorpay();
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final order = widget.order;
    // Inside your _OrderCompletionScreenState
    void _openRazorpayCheckout(double amount) {
      final paymentProvider = PaymentProvider();
      paymentProvider.openCheckout(
        amount: amount,
        name: "YourBusinessName",
        contact: widget.order.order.user.mobile,
        email: widget.order.order.user.email ?? "user@example.com",
        razorpayKey: "rzp_test_abxlaqxeELQipK",
        onPaymentSuccess: (paymentId, orderId, signature) async {
          // ✅ After successful payment, execute the same logic as Cash
          await _showOtpDialog(widget.order.id, widget.order.order.user.mobile);
          paymentProvider.disposeRazorpay();
        },
        onPaymentFailure: () {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text("Payment failed ❌")));
          paymentProvider.disposeRazorpay();
        },
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xfff5f6fa),
      appBar: AppBar(
        title: const Text("Complete Order"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: AppColors.primary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔹 Order Summary Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  colors: [Colors.white.withOpacity(0.9), Colors.white],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(LucideIcons.package, color: Colors.deepPurple),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          "Order No: ${order.order.orderNo}",
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 20),
                  Row(
                    children: [
                      const Icon(LucideIcons.creditCard, color: Colors.blue),
                      const SizedBox(width: 10),
                      Text("Amount: ₹${order.order.amount}"),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(LucideIcons.calendar, color: Colors.teal),
                      const SizedBox(width: 10),
                      Text("Delivery Date: ${order.deliveryDate}"),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(LucideIcons.info, color: Colors.orange),
                      const SizedBox(width: 10),
                      Text("Order Status: ${order.order.status}"),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(
                        order.order.isPaymentDone == 1
                            ? LucideIcons.badgeCheck
                            : Icons.error,
                        color: order.order.isPaymentDone == 1
                            ? Colors.green
                            : Colors.red,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        "Payment Status: ${order.order.isPaymentDone == 1 ? "Paid" : "Pending"}",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: order.order.isPaymentDone == 1
                              ? Colors.green
                              : Colors.red,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // 🔹 Payment Section
            if (order.order.isPaymentDone == 1) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: const Center(
                  child: Text(
                    "Already Paid",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ),
              ),
            ],
            const SizedBox(height: 30),

            if (order.order.isPaymentDone != 1) ...[
              const Text(
                "Select Payment Method",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() => selectedPayment = "Cash");
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: selectedPayment == "Cash"
                              ? Colors.blue
                              : Colors.grey.shade200,
                        ),
                        child: Center(
                          child: Text(
                            "Cash",
                            style: TextStyle(
                              color: selectedPayment == "Cash"
                                  ? Colors.white
                                  : Colors.black,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),

                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() => selectedPayment = "Online");

                        // 🔹 Open Razorpay Checkout instead of showing QR
                        _openRazorpayCheckout(
                          double.parse(widget.order.order.amount ?? "0"),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: selectedPayment == "Online"
                              ? Colors.blue
                              : Colors.grey.shade200,
                        ),
                        child: Center(
                          child: Text(
                            "Online",
                            style: TextStyle(
                              color: selectedPayment == "Online"
                                  ? Colors.white
                                  : Colors.black,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Expanded(
                  //   child: GestureDetector(
                  //     onTap: () {
                  //       setState(() => selectedPayment = "Online");

                  //       // 🔹 Show QR Dialog for Online Payment
                  //       showDialog(
                  //         context: context,
                  //         builder: (_) => AlertDialog(
                  //           shape: RoundedRectangleBorder(
                  //             borderRadius: BorderRadius.circular(12),
                  //           ),
                  //           title: const Text("Scan to Pay"),
                  //           content: Column(
                  //             mainAxisSize: MainAxisSize.min,
                  //             children: [
                  //               QrImageView(
                  //                 data: _generateUPIQR(
                  //                     double.parse(order.order.amount ?? "0")),
                  //                 size: 220,
                  //               ),
                  //               const SizedBox(height: 12),
                  //               Text(
                  //                 "Amount: ₹${order.order.amount}",
                  //                 style: const TextStyle(
                  //                   fontWeight: FontWeight.bold,
                  //                   fontSize: 16,
                  //                 ),
                  //               ),
                  //             ],
                  //           ),
                  //           actions: [
                  //             TextButton(
                  //               onPressed: () => Navigator.pop(context),
                  //               child: const Text("Close"),
                  //             ),
                  //           ],
                  //         ),
                  //       );

                  //     },
                  //     child: Container(
                  //       padding: const EdgeInsets.symmetric(vertical: 14),
                  //       decoration: BoxDecoration(
                  //         borderRadius: BorderRadius.circular(12),
                  //         color: selectedPayment == "Online"
                  //             ? Colors.blue
                  //             : Colors.grey.shade200,
                  //       ),
                  //       child: Center(
                  //         child: Text(
                  //           "Online",
                  //           style: TextStyle(
                  //             color: selectedPayment == "Online"
                  //                 ? Colors.white
                  //                 : Colors.black,
                  //             fontWeight: FontWeight.w600,
                  //           ),
                  //         ),
                  //       ),
                  //     ),
                  //   ),
                  // ),
                ],
              ),
              const SizedBox(height: 40),
            ],

            // 🔹 Slide to Confirm
            Builder(
              builder: (context) {
                final GlobalKey<SlideActionState> _key = GlobalKey();
                return SlideAction(
                  key: _key,
                  outerColor: Colors.green,
                  innerColor: Colors.white,
                  elevation: 8,
                  borderRadius: 100,
                  text: "Slide to Confirm",
                  textStyle: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                  onSubmit: () async {
                    // Handle payment & OTP
                    await _handlePaymentAndOTP();

                    // Reset slider after action
                    _key.currentState?.reset();
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
