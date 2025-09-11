import 'package:dio/dio.dart';
import 'package:svr_employe/Constants/api_constants.dart';
import 'package:svr_employe/services/api_service.dart';
import '../../models/response/delivery reponse/send_delivery_otp_response.dart';

class SendDeliveryOtpRepository {
  final Dio _dio = ApiService.dio;

  Future<SendDeliveryOtpResponse> getDeliveryOtp(String userId) async {
    final response = await _dio.post(ApiConstants.senddeliveryOtpUrl(userId));
    return SendDeliveryOtpResponse.fromJson(response.data);
  }
}
