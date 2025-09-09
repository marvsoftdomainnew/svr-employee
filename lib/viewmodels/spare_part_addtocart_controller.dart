import 'package:flutter/material.dart';
import '../models/response/spare_part_addtocart_response.dart';
import '../repositories/spare_part_addtocart_repo.dart';

class SparePartAddToCartProvider extends ChangeNotifier {
  final SparePartAddToCartRepo _repo = SparePartAddToCartRepo();

  bool _isLoading = false;
  String _message = '';
  AddToServiceCartResponse? _response;

  bool get isLoading => _isLoading;
  String get message => _message;
  AddToServiceCartResponse? get response => _response;

 Future<void> addToCart({
  required String productId,
  required String bookingId,
  required String userId,
}) async {
  _isLoading = true;
  _message = '';
  notifyListeners();

  try {
    final result = await _repo.serviceAddToCart(
      productId: productId,
      bookingId: bookingId,
      userId: userId,
    );
    _response = result;
    _message = result.message;
  } catch (e) {
    _message = "Something went wrong: $e";
  } finally {
    _isLoading = false;
    notifyListeners();
  }
}

}
