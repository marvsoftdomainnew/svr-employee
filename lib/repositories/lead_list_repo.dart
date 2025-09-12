import 'package:dio/dio.dart';
import 'package:svr_employe/Constants/api_constants.dart';
import 'package:svr_employe/services/api_service.dart';

import '../models/response/leade_list_response.dart';

class LeadRepository {
  final Dio _dio = ApiService.dio;

  Future<LeadsListResponse> getLeads() async {
    final response = await _dio.get(ApiConstants.leadlistUrl);
    return LeadsListResponse.fromJson(response.data);
  }
}
