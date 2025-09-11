import 'package:flutter/material.dart';
import '../../Constants/app_colors.dart';
import '../models/response/service response/cart_spare_part_response.dart';

class PaymentSection extends StatefulWidget {
  final double totalAmount;
  final double originalTotal;
  final List<CartItem> cartItems;

  const PaymentSection({
    super.key,
    required this.totalAmount,
    required this.originalTotal,
    required this.cartItems,
  });

  @override
  State<PaymentSection> createState() => _PaymentSectionState();
}

class _PaymentSectionState extends State<PaymentSection> {
  String selectedMode = "cod"; // default COD

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 🔹 Payment Mode Selector
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              _paymentOption("Pay on Delivery", "cod"),
              _paymentOption("Online Payment", "online"),
            ],
          ),
        ),

        // 🔹 Bottom Button
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: const BoxDecoration(
            color: Colors.white,
            boxShadow: [BoxShadow(blurRadius: 4, color: Colors.black12)],
          ),
          child: Row(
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
                onPressed: () {
                  // 🔹 Here you can handle navigation or callback
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        selectedMode == "online"
                            ? "Online Payment Selected"
                            : "Cash on Delivery Selected",
                      ),
                    ),
                  );
                },
                child: Text(
                  selectedMode == "online" ? "Pay Now" : "Place Order",
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // 🔹 Payment Mode Option Widget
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
