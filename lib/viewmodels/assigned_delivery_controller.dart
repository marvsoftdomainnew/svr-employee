// import 'package:flutter/material.dart';
// import '../models/response/assigned_delivery_response.dart';
// import '../repositories/assigned_delivery_repo.dart';

// class AssignedDeliveryController with ChangeNotifier {
//   final AssignedDeliveryRepository _repository = AssignedDeliveryRepository();

//   bool isLoading = false;
//   String? errorMessage;
//   List<AssignedDeliveryData> deliveries = [];

//   /// Fetch assigned deliveries from API
//   Future<void> fetchAssignedDeliveries() async {
//     isLoading = true;
//     errorMessage = null;
//     notifyListeners();

//     try {
//       final response = await _repository.getAssignedDeliveries();

//       if (response.status) {
//         deliveries = response.data;
//       } else {
//         errorMessage = response.message.isNotEmpty
//             ? response.message
//             : 'Unknown error occurred.';
//       }
//     } catch (e) {
//       errorMessage = 'Failed to fetch deliveries. Please try again later.';
//     } finally {
//       isLoading = false;
//       notifyListeners();
//     }
//   }



//   Future<void> updateDeliveryStatus(String deliveryId, String newStatus) async {
//   try {
//     isLoading = true;
//     notifyListeners();

//     await _repository.updateDeliveryStatus(deliveryId, newStatus);

//     // Local list update
//     final index = deliveries.indexWhere((d) => d.id == deliveryId);
//     if (index != -1) {
//       deliveries[index] = deliveries[index].copyWith(status: newStatus);
//     }

//     isLoading = false;
//     notifyListeners();
//   } catch (e) {
//     isLoading = false;
//     errorMessage = 'Failed to update status. Please try again.';
//     notifyListeners();
//   }
// }

// }



import 'package:flutter/material.dart';
import '../models/response/assigned_delivery_response.dart';
import '../repositories/assigned_delivery_repo.dart';

class AssignedDeliveryController with ChangeNotifier {
  final AssignedDeliveryRepository _repository = AssignedDeliveryRepository();

  bool isLoading = false;
  String? errorMessage;
  List<AssignedDeliveryData> deliveries = [];

  /// Fetch assigned deliveries from API
  Future<void> fetchAssignedDeliveries() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final response = await _repository.getAssignedDeliveries();

      if (response.status) {
        deliveries = response.data;

        // 👇 Dummy order yahin add karo
        deliveries.add(
          AssignedDeliveryData(
            id: 'dummy-1',
            orderId: "DUMMY-101",
            employeeId: "EMP-DUMMY",
            deliveryDate: DateTime.now().toString().split(" ").first,
            status: "picked",
            createdAt: '',
            updatedAt: '',
          ),
        );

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
