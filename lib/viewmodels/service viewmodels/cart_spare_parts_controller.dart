import 'package:flutter/material.dart';
import '../../models/response/service response/cart_spare_part_response.dart';
import '../../repositories/service repo/cart_spareparts_repo.dart';

class CartSparePartsController extends ChangeNotifier {
  final _repo = CartSparepartsRepo();

  // ✅ bookingId ke hisaab se cart store hoga
  final Map<String, List<CartItem>> _carts = {};
  bool isLoading = false;

  List<CartItem> getCart(String bookingId) {
    return _carts[bookingId] ?? [];
  }

  Future<void> fetchCartItems(String bookingId, String userId) async {
    isLoading = true;
    notifyListeners();

    try {
      final response = await _repo.getCartSpareParts(
        bookingId: bookingId,
        userId: userId,
      );
      _carts[bookingId] = response.data;
    } catch (e) {
      _carts[bookingId] = [];
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}


// class CartSparePartsController extends ChangeNotifier {
//   final _repo = CartSparepartsRepo();

//   List<CartItem> cartItems = [];
//   bool isLoading = false;
//   String errorMessage = '';

//   Future<void> fetchCartItems(String bookingId, String userId) async {
//     isLoading = true;
//     notifyListeners();

//     try {
//       final response = await _repo.getCartSpareParts(
//         bookingId: bookingId,
//         userId: userId,
//       );
//       cartItems = response.data;
//       errorMessage = '';
//     } catch (e) {
//       cartItems = [];
//       errorMessage = e.toString();
//     } finally {
//       isLoading = false;
//       notifyListeners();
//     }
//   }
// }
