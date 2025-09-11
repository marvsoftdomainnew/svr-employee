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

      if (response.status && response.data != null) {
        // API single object deta hai, isliye direct assign
        final delivery = response.data;

        final computedStatus =
            delivery.pickupAt == null ? "pending" : "picked";

        // replace status with computed
        deliveryDetails = response.copyWith(
          data: delivery.copyWith(status: computedStatus),
        );
      } else {
        errorMessage = response.message.isNotEmpty
            ? response.message
            : 'No details found.';
      }
    } catch (e) {
      errorMessage = 'Failed to fetch delivery details. Please try again later.';
      debugPrint('❌ Error fetching delivery details: $e');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  /// Update delivery status for the current delivery
  Future<void> updateDeliveryStatus(String newStatus) async {
    if (deliveryDetails == null) return;

    try {
      isLoading = true;
      notifyListeners();

      await _repository.updateDeliveryStatus(
        deliveryId: deliveryDetails!.data.id, // ✅ fixed: use data.id
        newStatus: newStatus,
      );

      deliveryDetails = deliveryDetails!.copyWith(
        data: deliveryDetails!.data.copyWith(status: newStatus),
      );
    } catch (e) {
      errorMessage = 'Failed to update status. Please try again.';
      debugPrint('❌ Error updating status: $e');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
