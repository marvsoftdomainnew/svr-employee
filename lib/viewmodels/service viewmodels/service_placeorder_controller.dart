import 'package:flutter/material.dart';
import '../../models/request/service request/service_placeorder_request.dart';
import '../../models/response/service response/service_placeorder_response.dart';
import '../../repositories/service repo/service_placeorder_repo.dart';

class ServicePlaceOrderController extends ChangeNotifier {
  final ServicePlaceOrderRepository _repository;

  ServicePlaceOrderController(this._repository);

  bool isLoading = false;
  ServicePlaceorderResponse? response;
  String? errorMessage;

  /// Place order API call
  Future<void> placeOrder(ServicePlaceorderRequest request, String serviceId) async {
    isLoading = true;
    errorMessage = null;
    response = null;
    notifyListeners();

    // API call via repository
    response = await _repository.placeOrder(request, serviceId);

    if (!response!.status) {
      errorMessage = response!.message;
    }

    isLoading = false;
    notifyListeners();
  }

  /// Reset controller state
  void reset() {
    isLoading = false;
    response = null;
    errorMessage = null;
    notifyListeners();
  }
}
