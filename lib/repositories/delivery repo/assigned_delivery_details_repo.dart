import 'package:dio/dio.dart';
import 'package:svr_employe/Constants/api_constants.dart';
import 'package:svr_employe/models/response/delivery%20reponse/assigned_delivery_response.dart';
import 'package:svr_employe/services/api_service.dart';

class AssignedDeliveryDetailsRepo {
  final Dio _dio = ApiService.dio;

  // Future<AssignedDeliveryResponse> getAssignedDeliveries() async {
  //   final response = await _dio.get(ApiConstants.getAssignedDeliveriesUrl);
  //   return AssignedDeliveryResponse.fromJson(response.data);
  // }

  Future<void> updateDeliveryStatus({
    required String deliveryId,
    required String newStatus,
  }) async {
    final url = "${ApiConstants.deliveryPickupUrl}/$deliveryId"; 
    await _dio.post(
      url,
      data: {"status": newStatus}, 
    );
  }

  Future<AssignedDeliveryResponse> getDeliveryById(String deliveryId) async {
    final url = "${ApiConstants.getAssignedDeliveriesUrl}/$deliveryId";
    final response = await _dio.get(url);
    return AssignedDeliveryResponse.fromJson(response.data);
  }
}
