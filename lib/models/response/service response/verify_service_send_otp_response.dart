class VerifyServiceSendOtpResponse {
  final bool? status;
  final int? statusCode;
  final String? message;
  final OtpData? data;

  VerifyServiceSendOtpResponse({
    this.status,
    this.statusCode,
    this.message,
    this.data,
  });

  factory VerifyServiceSendOtpResponse.fromJson(Map<String, dynamic> json) {
    return VerifyServiceSendOtpResponse(
      status: json['status'] as bool?,
      statusCode: json['statusCode'] as int?,
      message: json['message'] as String?,
      data: json['data'] != null ? OtpData.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'statusCode': statusCode,
      'message': message,
      'data': data?.toJson(),
    };
  }
}

class OtpData {
  final int? otp;

  OtpData({this.otp});

  factory OtpData.fromJson(Map<String, dynamic> json) {
    return OtpData(
      otp: json['otp'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'otp': otp,
    };
  }
}
