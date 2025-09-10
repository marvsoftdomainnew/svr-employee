import 'package:flutter/material.dart';

import '../../models/response/delivery reponse/assigned_delivery_details_response.dart';
import '../../repositories/delivery repo/assigned_delivery_details_repo.dart';

class DeliveryDetailsController with ChangeNotifier {
  final AssignedDeliveryDetailsRepo _repository = AssignedDeliveryDetailsRepo();

  bool isLoading = false;
  String? errorMessage;

  AssignedDeliveryDetailResponse? deliveryDetails;

  /// Fetch single delivery details by ID
  Future<void> fetchDeliveryDetails(String deliveryId) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final response = await _repository.getDeliveryById(deliveryId);

      if (response.status && response.data.isNotEmpty) {
        // Assuming API returns list with single delivery
        final delivery = response.data.first;
        final computedStatus = delivery.pickupAt == null ? "pending" : "picked";

        deliveryDetails =
            delivery.copyWith(status: computedStatus)
                as AssignedDeliveryDetailResponse?;
      } else {
        errorMessage = response.message.isNotEmpty
            ? response.message
            : 'No details found.';
      }
    } catch (e) {
      errorMessage =
          'Failed to fetch delivery details. Please try again later.';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  

  // /// Update delivery status for the current delivery
  Future<void> updateDeliveryStatus(String newStatus) async {
    if (deliveryDetails == null) return;

    try {
      isLoading = true;
      notifyListeners();

      await _repository.updateDeliveryStatus(deliveryDetails!.id, newStatus);

      // Update local object
      deliveryDetails = deliveryDetails!.copyWith(status: newStatus);
    } catch (e) {
      errorMessage = 'Failed to update status. Please try again.';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

}



