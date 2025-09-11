import 'package:flutter/material.dart';
import '../../models/response/service response/assigned_service_response.dart';
import '../../repositories/service repo/service_repository.dart';

class AssignedServiceController with ChangeNotifier {
  final ServiceRepository _repository= ServiceRepository();

  bool isLoading = false;
  String? errorMessage;
  List<Data> orders = [];

  Future<void> fetchOrders() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final response = await _repository.getServices();
      if (response.status == true) {
        orders = response.data ?? [];
      } else {
        errorMessage = response.message ?? 'Unknown error occurred.';
      }
    } catch (e) {
      errorMessage = 'Failed to fetch orders. Please try again later.';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

}
