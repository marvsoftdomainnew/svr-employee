

import '../../Constants/api_constants.dart';
import '../../models/response/service response/remove_cartitem_response.dart';
import '../../services/api_service.dart';

class RemoveCartItemRepo {
  final _dio = ApiService.dio;

  Future<DeleteCartResponse> removeFromCart({
    required String cartId,
  }) async {
    final url = "${ApiConstants.removeFromCartUrl}/$cartId";

    final response = await _dio.post(url);
    return DeleteCartResponse.fromJson(response.data);
  }
}
