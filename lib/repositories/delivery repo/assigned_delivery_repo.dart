import 'package:dio/dio.dart';
import 'package:svr_employe/Constants/api_constants.dart';
import 'package:svr_employe/models/response/delivery%20reponse/assigned_delivery_response.dart';
import 'package:svr_employe/services/api_service.dart';

class AssignedDeliveryRepository {
  final Dio _dio = ApiService.dio;

  Future<AssignedDeliveryResponse> getAssignedDeliveries() async {
    final response = await _dio.get(ApiConstants.getAssignedDeliveriesUrl);
    return AssignedDeliveryResponse.fromJson(response.data);
  }

  Future<void> updateDeliveryStatus(String deliveryId, String newStatus) async {
    await _dio.post(
      "${ApiConstants.deliveryPickupUrl}/$deliveryId",
      data: {"status": newStatus},
    );
  }
}
