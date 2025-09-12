import 'package:dio/dio.dart';
import 'package:svr_employe/Constants/api_constants.dart';
import 'package:svr_employe/services/api_service.dart';

import '../../models/response/service response/verify_service_verify_otp_response.dart';

class VerifyServiceVerifyOtpRepository {
  final Dio _dio = ApiService.dio;

  Future<VerifyServiceVerifyOtpResponse> verifyOtp(String id, int otp) async {
    final response = await _dio.post(ApiConstants.verifyOtpUrl(id),
      data: {"otp": otp},);
    return VerifyServiceVerifyOtpResponse.fromJson(response.data);
  }
}
