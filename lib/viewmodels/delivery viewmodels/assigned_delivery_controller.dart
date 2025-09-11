import 'package:flutter/material.dart';
import '../../models/response/delivery reponse/assigned_delivery_response.dart';
import '../../repositories/delivery repo/assigned_delivery_repo.dart';

class AssignedDeliveryController with ChangeNotifier {
  final AssignedDeliveryRepository _repository = AssignedDeliveryRepository();

  bool isLoading = false;
  String? errorMessage;
  List<AssignedDeliveryData> deliveries = [];

Future<void> fetchAssignedDeliveries() async {
  isLoading = true;
  errorMessage = null;
  notifyListeners();

  try {
    final response = await _repository.getAssignedDeliveries();

    if (response.status) {
      deliveries = response.data.map((delivery) {
        String computedStatus;

        if (delivery.deliveredAt != null) {
          computedStatus = "delivered";
        } else if (delivery.pickupAt != null) {
          computedStatus = "picked";
        } else {
          computedStatus = "pending";
        }

        return delivery.copyWith(status: computedStatus);
      }).toList();
    } else {
      errorMessage = response.message.isNotEmpty
          ? response.message
          : 'Unknown error occurred.';
    }
  } catch (e) {
    errorMessage = 'Failed to fetch deliveries. Please try again later.';
  } finally {
    isLoading = false;
    notifyListeners();
  }
}

  /// Update delivery status
  Future<void> updateDeliveryStatus(String deliveryId, String newStatus) async {
    try {
      isLoading = true;
      notifyListeners();

      await _repository.updateDeliveryStatus(deliveryId, newStatus);

      // Local list update
      final index = deliveries.indexWhere((d) => d.id == deliveryId);
      if (index != -1) {
        deliveries[index] = deliveries[index].copyWith(status: newStatus);
      }

      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      errorMessage = 'Failed to update status. Please try again.';
      notifyListeners();
    }
  }
}
