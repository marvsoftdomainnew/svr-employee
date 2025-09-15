class ServicePlaceorderResponse {
  final bool status;
  final int statusCode;
  final String message;

  ServicePlaceorderResponse({
    required this.status,
    required this.statusCode,
    required this.message,
  });

  // 🔹 From JSON
  factory ServicePlaceorderResponse.fromJson(Map<String, dynamic> json) {
    return ServicePlaceorderResponse(
      status: json['status'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
    );
  }

  // 🔹 To JSON (agar needed ho)
  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'statusCode': statusCode,
      'message': message,
    };
  }
}
