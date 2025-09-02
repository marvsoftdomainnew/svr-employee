import 'package:flutter/material.dart';

class WarrantyCard extends StatelessWidget {
  final String productName;
  final double productPrice;
  final String warrantyStartDate;
  final String lastServiceDate;
  final int remainingServices;

  // 🔹 props for button
  final String buttonText;
  final VoidCallback onClaim;

  const WarrantyCard({
    super.key,
    required this.productName,
    required this.productPrice,
    required this.warrantyStartDate,
    required this.lastServiceDate,
    required this.remainingServices,
    required this.buttonText,
    required this.onClaim,
  });

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Container(
      width: width * 0.96,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [Colors.blue.shade400, Colors.blue.shade800],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔹 Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      productName,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 0.5,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.yellowAccent.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      "₹${productPrice.toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.yellowAccent,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // 🔹 Warranty Start
              Row(
                children: [
                  const Icon(
                    Icons.calendar_today_rounded,
                    size: 20,
                    color: Colors.white,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      "Warranty Start: $warrantyStartDate",
                      style: const TextStyle(
                        fontSize: 15,
                        color: Colors.white70,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // 🔹 Last Service
              Row(
                children: [
                  const Icon(
                    Icons.build_circle_outlined,
                    size: 20,
                    color: Colors.white,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      "Last Service: $lastServiceDate",
                      style: const TextStyle(
                        fontSize: 15,
                        color: Colors.white70,
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  //                   Container(
                  //                     padding: const EdgeInsets.symmetric(
                  //                       horizontal: 14,
                  //                       vertical: 8,
                  //                     ),
                  //                     decoration: BoxDecoration(
                  //                       gradient: LinearGradient(
                  //                         colors: [Colors.white.withOpacity(0.25), Colors.white24],
                  //                       ),
                  //                       borderRadius: BorderRadius.circular(30),
                  //                       border: Border.all(color: Colors.white24, width: 1),
                  //                     ),
                  //                     child: Row(
                  //                       mainAxisSize: MainAxisSize.min,
                  //                       children: [
                  //                         const Icon(
                  //                           Icons.card_giftcard,
                  //                           size: 18,
                  //                           color: Colors.white,
                  //                         ),
                  //                         const SizedBox(width: 6),
                  //                         Text(
                  //                           "$remainingServices Free Services",
                  //                           style: const TextStyle(
                  //                             fontSize: 14,
                  //                             fontWeight: FontWeight.w600,
                  //                             color: Colors.white,
                  //                           ),
                  //                         ),
                  //                       ],
                  //                     ),
                  //                   ),
                  ElevatedButton(
                    onPressed: onClaim,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.blue.shade800,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 22,
                        vertical: 12,
                      ),
                      elevation: 4,
                    ),
                    child: Text(
                      buttonText,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}





// Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 14,
//                       vertical: 8,
//                     ),
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: [Colors.white.withOpacity(0.25), Colors.white24],
//                       ),
//                       borderRadius: BorderRadius.circular(30),
//                       border: Border.all(color: Colors.white24, width: 1),
//                     ),
//                     child: Row(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         const Icon(
//                           Icons.card_giftcard,
//                           size: 18,
//                           color: Colors.white,
//                         ),
//                         const SizedBox(width: 6),
//                         Text(
//                           "$remainingServices Free Services",
//                           style: const TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w600,
//                             color: Colors.white,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   ElevatedButton(
//                     onPressed: onClaim,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.white,
//                       foregroundColor: Colors.blue.shade800,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(30),
//                       ),
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 22,
//                         vertical: 12,
//                       ),
//                       elevation: 4,
//                     ),
//                     child: Text(
//                       buttonText,
//                       style: const TextStyle(
//                         fontSize: 15,
//                         fontWeight: FontWeight.w700,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
            
            