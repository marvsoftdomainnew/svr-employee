import 'package:dio/dio.dart';
import 'package:svr_employe/Constants/api_constants.dart';
import 'package:svr_employe/services/api_service.dart';

import '../../models/request/delivery request/delivery_compelition_request.dart';
import '../../models/response/delivery reponse/delivery_completion_response.dart';

class DeliveryCompletionRepository {
  final Dio _dio = ApiService.dio;

  Future<DeliveryCompletionResponse> verifyOtpAndCompleteDelivery(
    String deliveryId,
    DeliveryCompelitionRequest request,
  ) async {
    final response = await _dio.post(
      ApiConstants.completedeliveryUrl(deliveryId),
      data: request.toJson(),
    );

    return DeliveryCompletionResponse.fromJson(response.data);
  }
}
