import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/cart_spare_parts_controller.dart';
import '../viewmodels/spare_part_addtocart_controller.dart';
import '../viewmodels/spare_parts_controller.dart';
import '../viewmodels/update_quantity_controller.dart';

class SparePartsTrigger extends StatefulWidget {
  final String bookingId;
  final String userId;

  const SparePartsTrigger({
    super.key,
    required this.bookingId,
    required this.userId,
  });

  @override
  State<SparePartsTrigger> createState() => _SparePartsTriggerState();
}

class _SparePartsTriggerState extends State<SparePartsTrigger> {
  @override
  void initState() {
    super.initState();
    _initSparePartsFlow();
  }

  Future<void> _initSparePartsFlow() async {
    final cartProvider =
        Provider.of<CartSparePartsProvider>(context, listen: false);
    await cartProvider.fetchCartItems();

    final sparePartsProvider =
        Provider.of<SparePartsProvider>(context, listen: false);
    await sparePartsProvider.fetchSpareParts();

    _openBottomSheet();
  }

  void _openBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.7,
        maxChildSize: 0.95,
        minChildSize: 0.4,
        builder: (context, scrollController) {
          return Consumer2<SparePartsProvider, CartSparePartsProvider>(
            builder: (context, sparePartsProvider, cartProvider, _) {
              final products = sparePartsProvider.spareParts;
              if (products.isEmpty) {
                return const Center(child: Text("No spare parts available"));
              }

              return GridView.builder(
                controller: scrollController,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.6,
                ),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  final inCart = cartProvider.isInCart(product.id); 
                  final quantity = inCart
                      ? cartProvider.getQuantity(product.)
                      : 1;

                  return SparePartCard(
                    product: product,
                    bookingId: widget.bookingId,
                    userId: widget.userId,
                    inCart: inCart,
                    quantity: quantity,
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class SparePartCard extends StatelessWidget {
  final dynamic product; // API model
  final String bookingId;
  final String userId;
  final bool inCart;
  final int quantity;

  const SparePartCard({
    super.key,
    required this.product,
    required this.bookingId,
    required this.userId,
    required this.inCart,
    required this.quantity,
  });

  @override
  Widget build(BuildContext context) {
    final addToCartProvider =
        Provider.of<SparePartAddToCartProvider>(context, listen: false);
    final updateQuantityController =
        Provider.of<UpdateCartQuantityController>(context, listen: false);

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            // Image
            Container(
              height: 100,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.grey[200],
                image: product.thumbnail != null
                    ? DecorationImage(
                        image: NetworkImage(product.thumbnail),
                        fit: BoxFit.cover,
                      )
                    : null,
              ),
              child: product.thumbnail == null
                  ? const Icon(Icons.image, size: 40, color: Colors.grey)
                  : null,
            ),
            const SizedBox(height: 4),
            Text(
              product.name,
              style:
                  const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              product.salePrice.toStringAsFixed(2),
              style: const TextStyle(fontSize: 12, color: Colors.green),
            ),

            // Quantity Selector
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.remove_circle_outline, size: 20),
                  onPressed: inCart && quantity > 1
                      ? () async {
                          await updateQuantityController.updateQuantity(
                              product.cartId, quantity - 1);
                        }
                      : null,
                ),
                Text(quantity.toString(), style: const TextStyle(fontSize: 14)),
                IconButton(
                  icon: const Icon(Icons.add_circle_outline, size: 20),
                  onPressed: inCart
                      ? () async {
                          await updateQuantityController.updateQuantity(
                              product.cartId, quantity + 1);
                        }
                      : null,
                ),
              ],
            ),

            // Add to Cart Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: inCart
                    ? null
                    : () async {
                        await addToCartProvider.addToCart(
                          productId: product.id,
                          bookingId: bookingId,
                          userId: userId,
                        );
                      },
                icon: Icon(
                  inCart ? Icons.check_circle : Icons.add_shopping_cart,
                  size: 16,
                ),
                label: Text(
                  inCart ? "Added" : "Add to Cart",
                  style: const TextStyle(fontSize: 12),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: inCart ? Colors.grey : Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
