import 'package:dio/dio.dart';
import 'package:svr_employe/Constants/api_constants.dart';
import 'package:svr_employe/models/response/service%20response/verify_service_send_otp_response.dart';
import 'package:svr_employe/services/api_service.dart';

class VerifyServiceSendOtpRepository {
  final Dio _dio = ApiService.dio;

  Future<VerifyServiceSendOtpResponse> getOtp(String userId) async {
    final response = await _dio.post(ApiConstants.sendOtpUrl(userId));
    return VerifyServiceSendOtpResponse.fromJson(response.data);
  }
}
