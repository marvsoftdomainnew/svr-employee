class PickedupDeliveryResponse {
  final bool status;
  final int statusCode;
  final String message;

  PickedupDeliveryResponse({
    required this.status,
    required this.statusCode,
    required this.message,
  });

  factory PickedupDeliveryResponse.fromJson(Map<String, dynamic> json) {
    return PickedupDeliveryResponse(
      status: json['status'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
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
