import 'package:flutter/material.dart';
import '../../models/request/delivery request/warrenty_registration_request.dart';
import '../../models/response/delivery reponse/warenty_registration_response.dart';
import '../../repositories/delivery repo/warrenty_registration_repo.dart';

class WarrantyRegistrationProvider with ChangeNotifier {
  final WarrantyRegistrationRepository _repository =
      WarrantyRegistrationRepository();

  bool _isLoading = false;
  String? _errorMessage;
  WarentyRegistrationResponse? _response;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  WarentyRegistrationResponse? get response => _response;
  Future<WarentyRegistrationResponse?> registerWarranty(
    WarrentyRegistrationRequest request,
  ) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await _repository.registerWarranty(request);
      _response = result;
      return result; // 👈 response return karo
    } catch (e) {
      _errorMessage = e.toString();
      return null; // 👈 agar error aaya to null
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
