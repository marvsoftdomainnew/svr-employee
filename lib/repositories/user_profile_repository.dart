import 'package:dio/dio.dart';
import 'package:svr_employe/Constants/api_constants.dart';
import 'package:svr_employe/models/response/profile_response.dart';
import 'package:svr_employe/services/api_service.dart';


class ProfileRepo {
  final Dio _dio = ApiService.dio;

  Future<EmployeeProfileResponse> getProfile() async {
    final response = await _dio.get(ApiConstants.profileUrl);
    return EmployeeProfileResponse.fromJson(response.data);
  }
}
