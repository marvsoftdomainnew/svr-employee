import 'package:dio/dio.dart';
import 'package:svr_employe/Constants/api_constants.dart';
import 'package:svr_employe/models/response/profile_response.dart';
import 'package:svr_employe/models/response/service_request_response.dart';
import 'package:svr_employe/services/api_service.dart';

class ServiceRepository {
  final Dio _dio = ApiService.dio;

  Future<ServiceRequestResponse> getServices() async {
    final response = await _dio.get(ApiConstants.getServicesUrl);
    return ServiceRequestResponse.fromJson(response.data);
  }
}
