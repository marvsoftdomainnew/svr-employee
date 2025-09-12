import 'package:flutter/material.dart';
import '../models/request/create_lead_request.dart';
import '../models/response/create_lead_response.dart';
import '../repositories/create_lead_repo.dart';

class CreateLeadController extends ChangeNotifier {
  final CreateLeadRepo _repository;

  CreateLeadController({CreateLeadRepo? repository})
      : _repository = repository ?? CreateLeadRepo();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  CreateLeadResponse? _leadResponse;
  CreateLeadResponse? get leadResponse => _leadResponse;

  Future<void> submitLead(CreateLeadRequest request) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _repository.createLead(request);
      _leadResponse = response;

      if (!response.status) {
        _errorMessage = response.message;
      }
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Reset controller state
  void reset() {
    _isLoading = false;
    _errorMessage = null;
    _leadResponse = null;
    notifyListeners();
  }
}
