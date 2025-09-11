class SendDeliveryOtpResponse {
  final bool status;
  final int statusCode;
  final String message;
  final DeliveryOtpData? data;

  SendDeliveryOtpResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    this.data,
  });

  factory SendDeliveryOtpResponse.fromJson(Map<String, dynamic> json) {
    return SendDeliveryOtpResponse(
      status: json['status'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
      data: json['data'] != null ? DeliveryOtpData.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'status': status,
        'statusCode': statusCode,
        'message': message,
        'data': data?.toJson(),
      };
}

class DeliveryOtpData {
  final int otp;

  DeliveryOtpData({required this.otp});

  factory DeliveryOtpData.fromJson(Map<String, dynamic> json) {
    return DeliveryOtpData(
      otp: json['otp'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        'otp': otp,
      };
}
