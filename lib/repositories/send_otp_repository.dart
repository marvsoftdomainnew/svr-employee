import 'package:dio/dio.dart';
import 'package:svr_employe/Constants/api_constants.dart';
import 'package:svr_employe/models/response/send_otp_response.dart';
import 'package:svr_employe/services/api_service.dart';

class SendOtpRepository {
  final Dio _dio = ApiService.dio;

  Future<SendOtpResponse> getOtp(String userId) async {
    final response = await _dio.post(ApiConstants.sendOtpUrl(userId));
    return SendOtpResponse.fromJson(response.data);
  }
}
// import 'package:dio/dio.dart';
// import 'package:svr_employe/Constants/api_constants.dart';
// import 'package:svr_employe/services/api_service.dart';

// class SendOtpRepository {
//   final Dio _dio = ApiService.dio;

//   Future<SendOtpResponse> getOtp(String userId) async {
//     final response = await _dio.post(ApiConstants.sendOtpUrl(userId));
//     return SendOtpResponse.fromJson(response.data);
//   }
// }