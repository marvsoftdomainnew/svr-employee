import 'package:dio/dio.dart';
import 'package:svr_employe/Constants/api_constants.dart';
import 'package:svr_employe/models/response/service response/complete_service_response.dart';
import 'package:svr_employe/services/api_service.dart';

class CompleteServiceRepository {
  final Dio _dio = ApiService.dio;

  Future<CompleteServiceResponse> completeService(String id) async {
    final response = await _dio.post(
      ApiConstants.completeserviceUrl(id), 
    );
    return CompleteServiceResponse.fromJson(response.data);
  }
}
