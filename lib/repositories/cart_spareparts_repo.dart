import 'package:dio/dio.dart';
import 'package:svr_employe/Constants/api_constants.dart';
import 'package:svr_employe/services/api_service.dart';

import '../models/response/cart_spare_part_response.dart';

class CartSparepartsRepo {
  final Dio _dio = ApiService.dio;

  Future<CartSparePartResponse> getcartspareparts() async {
    final response = await _dio.get(ApiConstants.getcartproductsUrl);
    return CartSparePartResponse.fromJson(response.data);
  }
}
