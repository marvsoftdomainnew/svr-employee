class DeliveryCompelitionRequest {
  final String mobile;
  final String otp;

  DeliveryCompelitionRequest({required this.mobile, required this.otp});

  Map<String, dynamic> toJson() {
    return {"mobile": mobile, "otp": otp};
  }
}
