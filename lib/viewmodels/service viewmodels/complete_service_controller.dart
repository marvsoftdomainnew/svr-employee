import 'package:flutter/material.dart';
import 'package:svr_employe/models/response/service response/complete_service_response.dart';

import '../../repositories/service repo/complete_service_repo.dart';

class CompleteServiceController with ChangeNotifier {
  final CompleteServiceRepository _repository = CompleteServiceRepository();

  bool _isLoading = false;
  String? _errorMessage;
  CompleteServiceResponse? _response;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  CompleteServiceResponse? get response => _response;

  Future<void> completeService(String id) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final res = await _repository.completeService(id);
      _response = res;
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
