import 'package:flutter/material.dart';
import '../../models/response/delivery reponse/pickedup_delivery_response.dart';
import '../../repositories/delivery repo/pickup_delivery_repo.dart';

class PickupDeliveryController with ChangeNotifier {
  final PickupDeliveryRepo _repo = PickupDeliveryRepo();

  bool isLoading = false;
  String? errorMessage;
  PickedupDeliveryResponse? pickupResponse;

  /// Pickup delivery by ID
  Future<void> pickupDelivery(String deliveryId) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final res = await _repo.pickupDelivery(deliveryId);

      if (res.status) {
        pickupResponse = res;
      } else {
        errorMessage = res.message.isNotEmpty
            ? res.message
            : 'Something went wrong';
      }
    } catch (e) {
      errorMessage = 'Failed to pickup delivery. Please try again later.';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
