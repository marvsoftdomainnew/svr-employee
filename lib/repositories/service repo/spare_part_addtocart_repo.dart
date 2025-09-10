import 'package:dio/dio.dart';
import 'package:svr_employe/Constants/api_constants.dart';
import 'package:svr_employe/services/api_service.dart';
import '../../models/request/service request/spare_part_addtocart_request.dart';
import '../../models/response/service response/spare_part_addtocart_response.dart';

class SparePartAddToCartRepo {
  final Dio _dio = ApiService.dio;

  Future<AddToServiceCartResponse> serviceAddToCart({
    required String productId,
    required String bookingId,
    required String userId,
  }) async {
    final request = SparePartAddtocartRequest(
      bookingId: bookingId,
      userId: userId,
    );

    final response = await _dio.post(
      "${ApiConstants.addToCartUrl}/$productId",
      data: request.toJson(), // ✅ body भेजा
    );

    return AddToServiceCartResponse.fromJson(response.data);
  }
}
