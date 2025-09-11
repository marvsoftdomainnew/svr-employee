import 'package:flutter/material.dart';
import '../../models/request/delivery request/delivery_compelition_request.dart';
import '../../models/response/delivery reponse/delivery_completion_response.dart';
import '../../repositories/delivery repo/delivery_compelition_repo.dart';

class DeliveryCompletionController with ChangeNotifier {
  final DeliveryCompletionRepository _repository =
      DeliveryCompletionRepository();

  bool _isLoading = false;
  String? _errorMessage;
  DeliveryCompletionResponse? _response;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  DeliveryCompletionResponse? get response => _response;

  Future<bool> completeDelivery(
    String deliveryId,
    DeliveryCompelitionRequest request,
  ) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await _repository.verifyOtpAndCompleteDelivery(
        deliveryId,
        request,
      );
      _response = result;

      if (result.status) {
        return true;
      } else {
        _errorMessage = result.message;
        return false;
      }
    } catch (e) {
      _errorMessage = "Something went wrong: $e";
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
