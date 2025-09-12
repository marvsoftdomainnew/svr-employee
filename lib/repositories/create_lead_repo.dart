import 'package:dio/dio.dart';
import 'package:svr_employe/Constants/api_constants.dart';
import 'package:svr_employe/models/request/create_lead_request.dart';
import 'package:svr_employe/services/api_service.dart';

import '../models/response/create_lead_response.dart';

class CreateLeadRepo {
  final Dio _dio = ApiService.dio;
  Future<CreateLeadResponse> createLead(CreateLeadRequest request) async {
    final response = await _dio.post(
      ApiConstants.leadgenrationUrl,
      data: request.toJson(),
    );
    return CreateLeadResponse.fromJson(response.data);
  }
}
