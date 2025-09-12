import 'package:flutter/material.dart';
import '../models/response/leade_details_response.dart';
import '../repositories/lead_detail_repo.dart';

class LeadDetailController with ChangeNotifier {
  final LeadDetailRepository _repository = LeadDetailRepository();

  LeadData? _lead;
  LeadData? get lead => _lead;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;
  Future<void> fetchLeadById(String id) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _repository.getLeadById(id);
      _lead = response.data;
    } catch (e) {
      _errorMessage = e.toString();
      _lead = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
