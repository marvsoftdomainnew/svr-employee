class WarrentyRegistrationRequest {
  final String userId;
  final String orderId;
 
  final String serialNo;

  WarrentyRegistrationRequest({
    required this.userId,
    required this.orderId,
    required this.serialNo,
  });

  factory WarrentyRegistrationRequest.fromJson(Map<String, dynamic> json) {
    return WarrentyRegistrationRequest(
      userId: json['userId'] as String,
      orderId: json['orderId'] as String,
      // productId: json['productId'] as String,
      // warrantyPolicyId: json['warrantyPolicyId'] as String,
      serialNo: json['serialNo'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "userId": userId,
      // "employeeId": employeeId,
      "orderId": orderId,
      // "productId": productId,
      // "warrantyPolicyId": warrantyPolicyId,
      "serialNo": serialNo,
    };
  }
}
