import 'package:dio/dio.dart';
import 'package:svr_employe/Constants/api_constants.dart';

import 'package:svr_employe/services/api_service.dart';

import '../../models/request/service request/service_placeorder_request.dart';
import '../../models/response/service response/service_placeorder_response.dart';

class ServicePlaceOrderRepository {
  final Dio _dio = ApiService.dio;

  Future<ServicePlaceorderResponse> placeOrder(
    ServicePlaceorderRequest request,
    String serviceId,
  ) async {
    final response = await _dio.post(
      ApiConstants.serviceplaceorderUrl(serviceId),
      data: request.toJson(),
    );

    return ServicePlaceorderResponse.fromJson(response.data);
  }
}
