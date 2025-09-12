class ServicePlaceorderRequest {
  final String paymentMode;
  final String userId;

  ServicePlaceorderRequest({
    required this.paymentMode,
    required this.userId,
  });

  factory ServicePlaceorderRequest.fromJson(Map<String, dynamic> json) {
    return ServicePlaceorderRequest(
      paymentMode: json['paymentMode'] ?? '',
      userId: json['userId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'paymentMode': paymentMode,
      'userId': userId,
    };
  }
}
