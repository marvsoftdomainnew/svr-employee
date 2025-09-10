// import 'package:flutter/material.dart';
// import '../models/response/cart_spare_part_response.dart';
// import '../repositories/cart_spareparts_repo.dart';
//
// class CartSparePartsProvider extends ChangeNotifier {
//   final CartSparepartsRepo _repo = CartSparepartsRepo();
//
//   List<CartItem> cartItems = [];
//   bool isLoading = false;
//   String? errorMessage;
//
//   /// Fetch cart items from API
//   Future<void> fetchCartItems() async {
//     isLoading = true;
//     errorMessage = null;
//     notifyListeners();
//
//     try {
//       final response = await _repo.getcartspareparts();
//       if (response.status) {
//         cartItems = response.data; // direct assignment
//       } else {
//         cartItems = [];
//         errorMessage = response.message;
//       }
//     } catch (e) {
//       cartItems = [];
//       errorMessage = "Failed to load cart items: $e";
//     } finally {
//       isLoading = false;
//       notifyListeners();
//     }
//   }
//
//   /// Check if a product is in cart
//   bool isInCart(String productId) {
//     return cartItems.any((item) => item.product.id == productId);
//   }
//
//   // /// Add item locally (optional)
//   // void addToCart(CartItem item) {
//   //   if (!isInCart(item.product.id)) {
//   //     cartItems.add(item);
//   //     notifyListeners();
//   //   }
//   // }
// }




import 'package:flutter/material.dart';
import '../models/response/cart_spare_part_response.dart';
import '../repositories/cart_spareparts_repo.dart';

class CartSparePartsController extends ChangeNotifier {
  final _repo = CartSparepartsRepo();

  List<CartItem> cartItems = [];
  bool isLoading = false;

  Future<void> fetchCartItems() async {
    isLoading = true;
    notifyListeners();

    try {
      final response = await _repo.getcartspareparts();
      cartItems = response.data;
    } catch (e) {
      cartItems = [];
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
