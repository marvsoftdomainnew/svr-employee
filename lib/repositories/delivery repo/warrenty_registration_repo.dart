import 'package:dio/dio.dart';
import 'package:svr_employe/Constants/api_constants.dart';
import 'package:svr_employe/services/api_service.dart';

import '../../models/request/delivery request/warrenty_registration_request.dart';
import '../../models/response/delivery reponse/warenty_registration_response.dart';


class WarrantyRegistrationRepository {
  final Dio _dio = ApiService.dio;

  Future<WarentyRegistrationResponse> registerWarranty(
    WarrentyRegistrationRequest request,
  ) async {
    final response = await _dio.post(
      ApiConstants.registerWarrantyUrl,
      data: request.toJson(),
    );

    return WarentyRegistrationResponse.fromJson(response.data);
  }
}
