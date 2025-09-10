import 'package:dio/dio.dart';
import 'package:svr_employe/Constants/api_constants.dart';
import 'package:svr_employe/services/api_service.dart';

import '../../models/response/delivery reponse/pickedup_delivery_response.dart';

class PickupDeliveryRepo {
  final Dio _dio = ApiService.dio;

  /// Call delivery pickup API
  Future<PickedupDeliveryResponse> pickupDelivery(String deliveryId) async {
    try {
      final response = await _dio.post(
        "${ApiConstants.deliveryPickupUrl}/$deliveryId",
      );

      return PickedupDeliveryResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(
          e.response?.data['message'] ?? "Failed to pickup delivery");
    }
  }
}
