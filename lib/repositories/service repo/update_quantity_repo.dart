import 'package:svr_employe/Constants/api_constants.dart';
import 'package:svr_employe/services/api_service.dart';

import '../../models/response/service response/update_cart_quantity_response.dart';

class UpdateCartQuantityRepo {
  final _dio = ApiService.dio;

  Future<UpdateCartQuantityResponse> updateCartQuantity({
    required String itemId, 
    required int quantity,
  }) async {
    final url = "${ApiConstants.updateCartQuantityUrl}/$itemId";

    final response = await _dio.post(
      url,
      data: {
        'quantity': quantity,
      },
    );

    return UpdateCartQuantityResponse.fromJson(response.data);
  }
}
