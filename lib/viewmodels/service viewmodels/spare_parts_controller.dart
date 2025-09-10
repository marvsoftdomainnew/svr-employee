// import 'package:flutter/material.dart';
// import '../models/response/spare_parts_response.dart';
// import '../repositories/spareparts_repository.dart';
//
// class SparePartsProvider extends ChangeNotifier {
//   final SparepartsRepository _repository = SparepartsRepository();
//
//   bool _isLoading = false;
//   String _errorMessage = '';
//   List<SparePart> _spareParts = [];
//
//   bool get isLoading => _isLoading;
//   String get errorMessage => _errorMessage;
//   List<SparePart> get spareParts => _spareParts;
//
//   // ✅ Fetch spare parts from API
//   Future<void> fetchSpareParts() async {
//     _isLoading = true;
//     _errorMessage = '';
//     notifyListeners();
//
//     try {
//       final response = await _repository.getServices();
//       if (response.status && response.data.isNotEmpty) {
//         _spareParts = response.data;
//       } else {
//         _errorMessage = response.message.isNotEmpty
//             ? response.message
//             : "No spare parts found";
//         _spareParts = [];
//       }
//     } catch (e) {
//       _errorMessage = e.toString();
//       _spareParts = [];
//     } finally {
//       _isLoading = false;
//       notifyListeners();
//     }
//   }
//
//   // ✅ Optional: Clear spare parts
//   void clear() {
//     _spareParts = [];
//     _errorMessage = '';
//     notifyListeners();
//   }
// }




import 'package:flutter/material.dart';
import '../../models/response/service response/spare_parts_response.dart';
import '../../repositories/service repo/spareparts_repository.dart';

class SparePartsProvider with ChangeNotifier {
  final SparepartsRepository _sparepartsRepo = SparepartsRepository();

  bool _isLoading = false;
  String _errorMessage = '';
  List<SparePart> _sparePartsList = [];

  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  List<SparePart> get sparePartsList => _sparePartsList;

  Future<void> fetchSpareParts() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      final response = await _sparepartsRepo.getServices();
      if (response.status) {
        _sparePartsList = response.data;
      } else {
        _errorMessage = response.message.isNotEmpty
            ? response.message
            : "No spare parts found";
        _sparePartsList = [];
      }
    } catch (e) {
      debugPrint('🛑 Error: $e');
      _errorMessage = e.toString();
      _sparePartsList = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
