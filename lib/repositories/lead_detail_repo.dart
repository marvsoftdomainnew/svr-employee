import 'package:dio/dio.dart';
import 'package:svr_employe/Constants/api_constants.dart';
import 'package:svr_employe/models/response/leade_details_response.dart';
import 'package:svr_employe/services/api_service.dart';


class LeadDetailRepository {
  final Dio _dio = ApiService.dio;

  Future<LeadeDetailsResponse> getLeadById(String id) async {
    final String url = '${ApiConstants.leadlistUrl}/$id';

    final response = await _dio.get(url);

    return LeadeDetailsResponse.fromJson(response.data);
  }
}
