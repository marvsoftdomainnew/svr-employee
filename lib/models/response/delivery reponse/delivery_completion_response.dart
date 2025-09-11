class DeliveryCompletionResponse {
  final bool status;
  final int statusCode;
  final String message;

  DeliveryCompletionResponse({
    required this.status,
    required this.statusCode,
    required this.message,
  });

  factory DeliveryCompletionResponse.fromJson(Map<String, dynamic> json) {
    return DeliveryCompletionResponse(
      status: json['status'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "status": status,
      "statusCode": statusCode,
      "message": message,
    };
  }
}
