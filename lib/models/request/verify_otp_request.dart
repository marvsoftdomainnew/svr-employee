class VerifyOtpRequest {
  final int? otp;

  VerifyOtpRequest({this.otp});

  factory VerifyOtpRequest.fromJson(Map<String, dynamic> json) {
    return VerifyOtpRequest(
      otp: json['otp'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'otp': otp,
    };
  }
}
