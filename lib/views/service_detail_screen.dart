import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../Constants/app_colors.dart';
import '../../viewmodels/order_controller.dart';
import '../../viewmodels/verify_otp_controller.dart';
import '../models/response/service_request_response.dart';
import '../viewmodels/send_otp_controller.dart';
import '../viewmodels/spare_parts_controller.dart';
import '../widgets/extra_works_section.dart';
import '../widgets/spare_parts_bottom_sheet.dart';

class ServiceDetailScreen extends StatefulWidget {
  final Data order;
  const ServiceDetailScreen({super.key, required this.order});

  @override
  State<ServiceDetailScreen> createState() => _ServiceDetailScreenState();
}

class _ServiceDetailScreenState extends State<ServiceDetailScreen> {
  bool _showSpareParts = false;
  bool _showExtraWork = false;

  String _formatDateTime(String? date) {
    if (date == null) return '';
    try {
      return DateFormat('MMM d, yyyy  h:mm a').format(DateTime.parse(date));
    } catch (_) {
      return date;
    }
  }

  // ✅ Toast Helper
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

  // ✅ OTP Dialog
  void _showOtpDialog(
    BuildContext context,
    String id,
    OrderController controller,
    Data order,
  ) {
    final TextEditingController otpController = TextEditingController();
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return WillPopScope(
          onWillPop: () async => false,
          child: AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            title: const Text('OTP Verification'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('OTP has been sent to your mobile number.'),
                const SizedBox(height: 16),
                TextField(
                  controller: otpController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Enter OTP',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () async {
                  final otp = otpController.text.trim();
                  if (otp.isNotEmpty) {
                    final verifyOtpController =
                        Provider.of<VerifyOtpController>(
                          context,
                          listen: false,
                        );
                    final success = await verifyOtpController.verifyOtp(
                      id,
                      int.parse(otp),
                    );
                    if (success) {
                      controller.orders.removeWhere(
                        (element) => element.id == order.id,
                      );
                      controller.notifyListeners();
                      Navigator.of(context).pop();
                      Navigator.of(context).pop(); // Close detail screen
                      _showToast("OTP Verified", bg: AppColors.confirmGreen);
                    } else {
                      _showToast(
                        verifyOtpController.errorMessage ??
                            'Verification failed',
                        bg: Colors.red,
                      );
                    }
                  } else {
                    _showToast("Please enter OTP", bg: Colors.red);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Verify'),
              ),
            ],
          ),
        );
      },
    );
  }

  // ✅ Summary Dialog
  void _showSummaryDialog(
    BuildContext context,
    OrderController controller,
    Data order,
  ) {
    // final spareParts = SparePartsSectionState.selectedParts;
    final extraWorks = ExtraWorkSectionState.extraWorks;

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text("Service Summary"),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (_showSpareParts) ...[
                  const Text(
                    "Spare Parts:",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 6),
                  // if (spareParts.isEmpty) const Text("No spare parts selected"),
                  // ...spareParts.map(
                  //   (p) => Text("• ${p.name} (x${p.quantity})"),
                  // ),
                  const SizedBox(height: 16),
                ],
                if (_showExtraWork) ...[
                  const Text(
                    "Extra Work:",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 6),
                  if (extraWorks.isEmpty) const Text("No extra work added"),
                  ...extraWorks.map((w) => Text("• $w")),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(
              child: const Text("Cancel"),
              onPressed: () => Navigator.pop(ctx),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
              ),
              child: const Text("Proceed"),
              onPressed: () async {
                Navigator.pop(ctx); // close summary dialog

                final sendOtpController = Provider.of<SendOtpController>(
                  context,
                  listen: false,
                );

                final success = await sendOtpController.sendOtp(
                  order.userId ?? '',
                );

                if (success) {
                  _showToast(
                    "OTP sent successfully",
                    bg: AppColors.confirmGreen,
                  );
                  _showOtpDialog(context, order.id ?? '', controller, order);
                } else {
                  _showToast(
                    sendOtpController.errorMessage ??
                        "Failed to send OTP. Try again.",
                    bg: Colors.red,
                  );
                }
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = widget.order.user;
    final controller = Provider.of<OrderController>(context, listen: false);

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
                      widget.order.service?.name ?? "No Service Name",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    const SizedBox(height: 8),

                    // Description
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        widget.order.description ?? "No Description",
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),

                    const SizedBox(height: 24),

                    SwitchListTile(
                      title: const Text(
                        "Do you need Spare Parts?",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      value: _showSpareParts,
                      onChanged: (val) {
                        setState(() {
                          _showSpareParts = val;
                        });
                      },
                    ),
                    if (_showSpareParts) ...[
                      SparePartsTrigger(
                        bookingId: widget.order.id ?? '',
                        userId: widget.order.userId ?? '',
                      ),

                      const SizedBox(height: 12),
                      Consumer<SparePartsProvider>(
                        builder: (context, spareProvider, _) {
                          final selectedParts = spareProvider.spareParts
                              .where((p) => p.name != null && p.name.isNotEmpty)
                              .toList();

                          if (selectedParts.isEmpty) {
                            return const SizedBox(); // nothing to show
                          }

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 12),
                              const Text(
                                "Selected Spare Parts:",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 8),
                              SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: selectedParts.map((p) {
                                    return Card(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      elevation: 3,
                                      child: Padding(
                                        padding: const EdgeInsets.all(8),
                                        child: Column(
                                          children: [
                                            // Product Image
                                            Container(
                                              height: 100,
                                              width: double.infinity,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                color: Colors.grey[200],
                                                image: p.thumbnail != null
                                                    ? DecorationImage(
                                                        image: NetworkImage(
                                                          p.thumbnail!,
                                                        ),
                                                        fit: BoxFit.cover,
                                                      )
                                                    : null,
                                              ),
                                              child: p.thumbnail == null
                                                  ? const Icon(
                                                      Icons.image,
                                                      size: 40,
                                                      color: Colors.grey,
                                                    )
                                                  : null,
                                            ),

                                            Text(
                                              p.name,
                                              style: const TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold,
                                              ),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            Text(
                                              "${p.salePrice.toStringAsFixed(2)}",
                                              style: const TextStyle(
                                                fontSize: 12,
                                                color: Colors.green,
                                              ),
                                            ),
                                            // Row(
                                            //   mainAxisAlignment:
                                            //       MainAxisAlignment.center,
                                            //   children: [
                                            //     IconButton(
                                            //       icon: const Icon(
                                            //         Icons.remove_circle_outline,
                                            //         size: 20,
                                            //       ),
                                            //       onPressed: p.quantity > 1
                                            //           ? () {
                                            //               setState(() {
                                            //                 p.quantity--;
                                            //               });
                                            //             }
                                            //           : null,
                                            //     ),
                                            //     Text(
                                            //       p.quantity.toString(),
                                            //       style: const TextStyle(
                                            //         fontSize: 14,
                                            //       ),
                                            //     ),
                                            //     IconButton(
                                            //       icon: const Icon(
                                            //         Icons.add_circle_outline,
                                            //         size: 20,
                                            //       ),
                                            //       onPressed: () {
                                            //         setState(() {
                                            //           p.quantity++;
                                            //         });
                                            //       },
                                            //     ),
                                            //   ],
                                            // ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ],

                    const SizedBox(height: 16),

                    SwitchListTile(
                      title: const Text(
                        "Do you need Extra Work?",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      value: _showExtraWork,
                      onChanged: (val) {
                        setState(() {
                          _showExtraWork = val;
                        });
                      },
                    ),
                    if (_showExtraWork) const ExtraWorkSection(),

                    const SizedBox(height: 24),

                    const Text(
                      "User Information",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 16),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.lightPrimary.withOpacity(0.3),
                        border: Border.all(
                          color: AppColors.primary.withOpacity(0.3),
                        ),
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
                          Text(
                            "Created At: ${_formatDateTime(widget.order.createdAt)}",
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ✅ Bottom Button
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              child: ElevatedButton(
                onPressed: () {
                  _showSummaryDialog(context, controller, widget.order);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text("Complete"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
