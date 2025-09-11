import 'package:flutter/material.dart';
import '../../models/response/service response/spare_part_addtocart_response.dart';
import '../../repositories/service repo/spare_part_addtocart_repo.dart';

class SparePartAddToCartProvider with ChangeNotifier {
  final SparePartAddToCartRepo _repo = SparePartAddToCartRepo();

  final Map<String, bool> _loadingStates = {}; // productId -> isLoading
  String _message = '';
  AddToServiceCartResponse? _response;

  bool isLoading(String productId) => _loadingStates[productId] ?? false;
  String get message => _message;

  Future<bool> addToCart({
    required String productId,
    required String bookingId,
    required String userId,
  }) async {
    _loadingStates[productId] = true;
    _message = '';
    notifyListeners();

    try {
      _response = await _repo.serviceAddToCart(
        productId: productId,
        bookingId: bookingId,
        userId: userId,
      );
      _message = _response?.message ?? "Unknown response";
      return _response?.status ?? false;
    } catch (e) {
      _message = "Something went wrong: $e";
      return false;
    } finally {
      _loadingStates[productId] = false;
      notifyListeners();
    }
  }
}
