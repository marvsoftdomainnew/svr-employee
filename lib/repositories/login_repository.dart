import 'package:dio/dio.dart';
import 'package:svr_employe/models/request/loginorsignup_request.dart';
import 'package:svr_employe/models/response/loginorsignup_response.dart';
import '../constants/api_constants.dart';
import '../services/api_service.dart';

class LoginRepository {
  final Dio _dio = ApiService.dio;

  Future<LoginResponse> login(LoginRequest request) async {
    final response = await _dio.post(
      ApiConstants.loginUrl,
      data: request.toJson(),
      options: Options(
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );

    return LoginResponse.fromJson(response.data);
  }
}
