import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import '../Constants/api_constants.dart';
import '../Constants/app_colors.dart';
import '../viewmodels/service viewmodels/cart_spare_parts_controller.dart';
import '../viewmodels/service viewmodels/spare_part_addtocart_controller.dart';
import '../viewmodels/service viewmodels/spare_parts_controller.dart';
import '../models/response/service response/spare_parts_response.dart';

class SparePartsBottomSheet {
  static Future<T?> show<T>(
    BuildContext context, {
    required String bookingId,
    required String userId,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.85,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (_, scrollController) {
          return MultiProvider(
            providers: [
              ChangeNotifierProvider.value(
                value: Provider.of<SparePartsProvider>(context, listen: false),
              ),
              ChangeNotifierProvider.value(
                value: Provider.of<CartSparePartsController>(
                  context,
                  listen: false,
                ),
              ),
              ChangeNotifierProvider.value(
                value: Provider.of<SparePartAddToCartProvider>(
                  context,
                  listen: false,
                ),
              ),
            ],
            child: _SparePartsContent(
              bookingId: bookingId,
              userId: userId,
              scrollController: scrollController,
            ),
          );
        },
      ),
    );
  }
}

class _SparePartsContent extends StatefulWidget {
  final String bookingId;
  final String userId;
  final ScrollController scrollController;

  const _SparePartsContent({
    required this.bookingId,
    required this.userId,
    required this.scrollController,
  });

  @override
  State<_SparePartsContent> createState() => _SparePartsContentState();
}

class _SparePartsContentState extends State<_SparePartsContent> {
  bool _hasFetched = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!_hasFetched) {
        _hasFetched = true;

        // 1️⃣ Pehle cart items fetch karo service-wise
        final cartProvider = Provider.of<CartSparePartsController>(
          context,
          listen: false,
        );
        await cartProvider.fetchCartItems(widget.bookingId, widget.userId);

        // 2️⃣ Phir spare parts fetch karo
        await Provider.of<SparePartsProvider>(
          context,
          listen: false,
        ).fetchSpareParts();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          // Drag Handle
          Container(
            width: 40,
            height: 5,
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: Colors.grey[400],
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          Expanded(
            child: Consumer2<SparePartsProvider, CartSparePartsController>(
              builder: (context, sparePartsProvider, cartProvider, _) {
                if (sparePartsProvider.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (sparePartsProvider.errorMessage.isNotEmpty) {
                  return Center(child: Text(sparePartsProvider.errorMessage));
                }
                if (sparePartsProvider.sparePartsList.isEmpty) {
                  return const Center(child: Text("No products available"));
                }

                final cartItems = cartProvider.getCart(widget.bookingId);

                return GridView.builder(
                  controller: widget.scrollController,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.62,
                  ),
                  itemCount: sparePartsProvider.sparePartsList.length,
                  itemBuilder: (context, index) {
                    final product = sparePartsProvider.sparePartsList[index];

                    return _ProductItem(
                      product: product,
                      bookingId: widget.bookingId,
                      userId: widget.userId,
                      width: width,
                      cartItems: cartItems, // ✅ service-wise cart items
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ProductItem extends StatelessWidget {
  final SparePart product;
  final String bookingId;
  final String userId;
  final double width;
  final List cartItems;

  const _ProductItem({
    required this.product,
    required this.bookingId,
    required this.userId,
    required this.width,
    required this.cartItems,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height * 0.85;

    return Consumer<SparePartAddToCartProvider>(
      builder: (context, addToCartProvider, _) {
        final isInCart = cartItems.any(
          (item) => item.product.id == product.id,
        );
        final isLoading = addToCartProvider.isLoading;

        return InkWell(
          borderRadius: BorderRadius.circular(width * 0.04),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(width * 0.04),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: width * 0.02,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(width * 0.04),
                  ),
                  child: Image.network(
                    product.thumbnail != null
                        ? "${ApiConstants.imageurl}/${product.thumbnail}"
                        : "https://media-ik.croma.com/prod/https://media.tatacroma.com/Croma%20Assets/Small%20Appliances/Water%20Purifier/Images/212088_0_xvadqo.png?tr=w-640",
                    width: double.infinity,
                    height: 130,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(width * 0.025),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: width * 0.035,
                        ),
                      ),
                      SizedBox(height: height * 0.005),
                      Text(
                        product.description ?? '',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: width * 0.03,
                        ),
                      ),
                      SizedBox(height: height * 0.001),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "₹${product.salePrice}",
                            style: TextStyle(
                              color: Colors.orange,
                              fontWeight: FontWeight.bold,
                              fontSize: width * 0.04,
                            ),
                          ),
                          if (product.discount != "0.00" &&
                              product.discount != "0")
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: width * 0.02,
                                vertical: height * 0.003,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.green.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(width * 0.025),
                              ),
                              child: Text(
                                "Save ${product.discount}%",
                                style: TextStyle(
                                  color: Colors.green,
                                  fontSize: width * 0.025,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                        ],
                      ),
                      SizedBox(height: height * 0.01),
                      SizedBox(
                        width: double.infinity,
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          child: isInCart
                              ? OutlinedButton.icon(
                                  key: ValueKey("cart-${product.id}"),
                                  onPressed: null,
                                  icon: Icon(
                                    Icons.check_circle,
                                    color: Colors.green,
                                    size: width * 0.05,
                                  ),
                                  label: Text(
                                    'Added',
                                    style: TextStyle(
                                      color: Colors.green,
                                      fontSize: width * 0.035,
                                    ),
                                  ),
                                )
                              : ElevatedButton(
                                  key: ValueKey("add-${product.id}"),
                                  onPressed: isLoading
                                      ? null
                                      : () async {
                                          final success =
                                              await Provider.of<SparePartAddToCartProvider>(
                                            context,
                                            listen: false,
                                          ).addToCart(
                                            productId: product.id.toString(),
                                            bookingId: bookingId,
                                            userId: userId,
                                          );

                                          if (success) {
                                            await Provider.of<CartSparePartsController>(
                                              context,
                                              listen: false,
                                            ).fetchCartItems(bookingId, userId);
                                          }

                                          Fluttertoast.showToast(
                                            msg: Provider.of<SparePartAddToCartProvider>(
                                              context,
                                              listen: false,
                                            ).message,
                                          );
                                        },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.primary,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(width * 0.03),
                                    ),
                                  ),
                                  child: isLoading
                                      ? const SizedBox(
                                          width: 18,
                                          height: 18,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: Colors.white,
                                          ),
                                        )
                                      : Text(
                                          "Add to Cart",
                                          style: TextStyle(
                                            color: AppColors.white,
                                            fontSize: width * 0.035,
                                          ),
                                        ),
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
