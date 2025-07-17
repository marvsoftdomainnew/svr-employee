import 'package:dio/dio.dart';

class NetworkExceptions {
  static String getErrorMessage(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return "Connection Timeout";
      case DioExceptionType.sendTimeout:
        return "Send Timeout";
      case DioExceptionType.receiveTimeout:
        return "Receive Timeout";
      case DioExceptionType.badResponse:
        return "Received invalid status: ${error.response?.statusCode}";
      case DioExceptionType.cancel:
        return "Request Cancelled";
      default:
        return "Unexpected error occurred";
    }
  }
}
