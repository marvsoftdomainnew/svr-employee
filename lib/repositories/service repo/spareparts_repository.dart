import 'package:dio/dio.dart';
import 'package:svr_employe/Constants/api_constants.dart';
import 'package:svr_employe/services/api_service.dart';

import '../../models/response/service response/spare_parts_response.dart';

class SparepartsRepository {
  final Dio _dio = ApiService.dio;

  Future<SparePartResponse> getServices() async {
    final response = await _dio.get(ApiConstants.getSparePartsUrl);
    return SparePartResponse.fromJson(response.data);
  }
}
