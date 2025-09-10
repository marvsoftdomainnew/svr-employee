// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../models/response/spare_parts_response.dart';
// import '../viewmodels/spare_parts_controller.dart';
//
// class SparePartsTrigger extends StatefulWidget {
//   const SparePartsTrigger({super.key});
//
//   @override
//   State<SparePartsTrigger> createState() => _SparePartsTriggerState();
// }
//
// class _SparePartsTriggerState extends State<SparePartsTrigger> {
//   List<SparePartModel> parts = [];
//
//   @override
//   void initState() {
//     super.initState();
//     final provider =
//         Provider.of<SparePartsProvider>(context, listen: false);
//     provider.fetchSpareParts().then((_) {
//       setState(() {
//         parts = provider.spareParts
//             .map((p) => SparePartModel(
//                   id: p.id,
//                   name: p.name,
//                   salePrice: double.tryParse(p.salePrice.toString()) ?? 0.0,
//                   thumbnail: p.thumbnail,
//                 ))
//             .toList();
//       });
//       _openBottomSheet();
//     });
//   }
//
//   void _openBottomSheet() {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (ctx) {
//         return DraggableScrollableSheet(
//           expand: false,
//           initialChildSize: 0.7,
//           maxChildSize: 0.95,
//           minChildSize: 0.4,
//           builder: (context, scrollController) {
//             return Container(
//               padding: const EdgeInsets.all(12),
//               decoration: const BoxDecoration(
//                 color: Colors.white,
//                 borderRadius:
//                     BorderRadius.vertical(top: Radius.circular(20)),
//               ),
//               child: parts.isEmpty
//                   ? const Center(child: Text("No spare parts available"))
//                   : GridView.builder(
//                       controller: scrollController,
//                       gridDelegate:
//                           const SliverGridDelegateWithFixedCrossAxisCount(
//                         crossAxisCount: 2,
//                         crossAxisSpacing: 12,
//                         mainAxisSpacing: 12,
//                         childAspectRatio: 0.6,
//                       ),
//                       itemCount: parts.length,
//                       itemBuilder: (context, index) {
//                         final part = parts[index];
//                         return SparePartCard(
//                           part: part,
//                         );
//                       },
//                     ),
//             );
//           },
//         );
//       },
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return const SizedBox.shrink(); // Nothing shown inline
//   }
// }
//
// class SparePartCard extends StatefulWidget {
//   final SparePartModel part;
//   const SparePartCard({super.key, required this.part});
//
//   @override
//   State<SparePartCard> createState() => _SparePartCardState();
// }
//
// class _SparePartCardState extends State<SparePartCard> {
//   @override
//   Widget build(BuildContext context) {
//     final part = widget.part;
//
//     return Card(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       elevation: 3,
//       child: Padding(
//         padding: const EdgeInsets.all(8),
//         child: Column(
//           children: [
//             // Product Image
//             Container(
//               height: 100,
//               width: double.infinity,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(12),
//                 color: Colors.grey[200],
//                 image: part.thumbnail != null
//                     ? DecorationImage(
//                         image: NetworkImage(part.thumbnail!),
//                         fit: BoxFit.cover,
//                       )
//                     : null,
//               ),
//               child: part.thumbnail == null
//                   ? const Icon(Icons.image, size: 40, color: Colors.grey)
//                   : null,
//             ),
//             const SizedBox(height: 8),
//
//             // Name & Price
//             Text(
//               part.name,
//               style: const TextStyle(
//                   fontSize: 14, fontWeight: FontWeight.bold),
//               maxLines: 1,
//               overflow: TextOverflow.ellipsis,
//             ),
//             Text("\$${part.salePrice.toStringAsFixed(2)}",
//                 style: const TextStyle(fontSize: 12, color: Colors.green)),
//             const SizedBox(height: 8),
//
//             // Quantity Selector
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 IconButton(
//                   icon: const Icon(Icons.remove_circle_outline, size: 20),
//                   onPressed: part.quantity > 1
//                       ? () {
//                           setState(() {
//                             part.quantity--;
//                           });
//                         }
//                       : null,
//                 ),
//                 Text(part.quantity.toString(),
//                     style: const TextStyle(fontSize: 14)),
//                 IconButton(
//                   icon: const Icon(Icons.add_circle_outline, size: 20),
//                   onPressed: () {
//                     setState(() {
//                       part.quantity++;
//                     });
//                   },
//                 ),
//               ],
//             ),
//
//             const Spacer(),
//
//             // Add to Cart Button
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton.icon(
//                 onPressed: () {
//                   setState(() {
//                     part.selected = true;
//                   });
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     SnackBar(content: Text("${part.name} added to cart")),
//                   );
//                 },
//                 icon: const Icon(Icons.add_shopping_cart, size: 16),
//                 label: const Text("Add to Cart", style: TextStyle(fontSize: 12)),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.blue,
//                   foregroundColor: Colors.white,
//                   shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(6)),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// /// Your existing model
// class SparePartModel {
//   final String id;
//   final String name;
//   final double salePrice;
//   final String? thumbnail;
//   bool selected;
//   int quantity;
//
//   SparePartModel({
//     required this.id,
//     required this.name,
//     required this.salePrice,
//     this.thumbnail,
//     this.selected = false,
//     this.quantity = 1,
//   });
// }
