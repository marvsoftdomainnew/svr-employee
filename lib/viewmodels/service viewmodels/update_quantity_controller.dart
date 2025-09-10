import 'package:flutter/material.dart';

import '../../repositories/service repo/update_quantity_repo.dart';

class UpdateCartQuantityController extends ChangeNotifier {
  final UpdateCartQuantityRepo _repo = UpdateCartQuantityRepo();

  bool isLoading = false;
  String responseMessage = '';

  Future<bool> updateQuantity(String cartId, int newQuantity) async {
    try {
      isLoading = true;
      responseMessage = '';
      notifyListeners();

      final response = await _repo.updateCartQuantity(
        itemId: cartId,
        quantity: newQuantity,
      );

      if (response.status) {
        responseMessage = response.message;
        return true;
      } else {
        responseMessage = response.message;
        return false;
      }
    } catch (e) {
      responseMessage = "Something went wrong: $e";
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
