import 'package:flutter/material.dart';

import '../../repositories/service repo/remove_cartitem_repo.dart';

class RemoveCartItemController extends ChangeNotifier {
  final RemoveCartItemRepo _repo = RemoveCartItemRepo();

  bool isLoading = false;
  String responseMessage = '';

  Future<bool> removeItem(String cartId) async {
    try {
      isLoading = true;
      notifyListeners();

      final response = await _repo.removeFromCart(cartId: cartId);
      responseMessage = response.message;
      return response.status;
    } catch (e) {
      responseMessage = 'Failed to remove item.';
      print("RemoveCartItemController Error: $e");
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
