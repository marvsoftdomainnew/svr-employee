import 'package:dio/dio.dart';
import 'package:svr_employe/Constants/api_constants.dart';
import 'package:svr_employe/models/response/profile_response.dart';
import 'package:svr_employe/models/response/service%20response/assigned_service_response.dart';
import 'package:svr_employe/models/response/verify_otp_response.dart';
import 'package:svr_employe/services/api_service.dart';

class VerifyOtpRepository {
  final Dio _dio = ApiService.dio;

  Future<VerifyOtpResponse> verifyOtp(String id, int otp) async {
    final response = await _dio.post(ApiConstants.verifyOtpUrl(id),
      data: {"otp": otp},);
    return VerifyOtpResponse.fromJson(response.data);
  }
}
