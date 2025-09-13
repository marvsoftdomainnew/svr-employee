class WarrentyRegistrationRequest {
  final String userId;
  final String employeeId;
  final String orderId;
  final String productId;
  final String warrantyPolicyId;
  final String serialNo;

  WarrentyRegistrationRequest({
    required this.userId,
    required this.employeeId,
    required this.orderId,
    required this.productId,
    required this.warrantyPolicyId,
    required this.serialNo,
  });

  factory WarrentyRegistrationRequest.fromJson(Map<String, dynamic> json) {
    return WarrentyRegistrationRequest(
      userId: json['userId'] as String,
      employeeId: json['employeeId'] as String,
      orderId: json['orderId'] as String,
      productId: json['productId'] as String,
      warrantyPolicyId: json['warrantyPolicyId'] as String,
      serialNo: json['serialNo'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "userId": userId,
      "employeeId": employeeId,
      "orderId": orderId,
      "productId": productId,
      "warrantyPolicyId": warrantyPolicyId,
      "serialNo": serialNo,
    };
  }
}
