import 'package:flutter/foundation.dart';
import '../models/response/leade_list_response.dart';
import '../repositories/lead_list_repo.dart';

class LeadListController extends ChangeNotifier {
  final LeadRepository _repository;

  LeadListController({LeadRepository? repository})
      : _repository = repository ?? LeadRepository();

  bool isLoading = false;
  String? errorMessage;
  LeadsListResponse? _leadsResponse;

  List<LeadData> get leads => _leadsResponse?.data ?? [];

  /// Fetch leads from API
  Future<void> fetchLeads() async {
    _setLoading(true);

    try {
      final response = await _repository.getLeads();
      if (response.status) {
        _leadsResponse = response;
        errorMessage = null;
      } else {
        errorMessage = response.message;
      }
    } catch (e) {
      errorMessage = e.toString();
    }

    _setLoading(false);
  }

  void reset() {
    _leadsResponse = null;
    errorMessage = null;
    _setLoading(false);
  }

  /// Private helper to update loading state
  void _setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }
}
