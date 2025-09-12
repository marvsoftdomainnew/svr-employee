class VerifyServiceVerifyOtpResponse {
  final bool? status;
  final int? statusCode;
  final String? message;

  VerifyServiceVerifyOtpResponse({
    this.status,
    this.statusCode,
    this.message,
  });

  factory VerifyServiceVerifyOtpResponse.fromJson(Map<String, dynamic> json) {
    return VerifyServiceVerifyOtpResponse(
      status: json['status'] as bool?,
      statusCode: json['statusCode'] as int?,
      message: json['message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'statusCode': statusCode,
      'message': message,
    };
  }
}
