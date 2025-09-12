class CreateLeadResponse {
  final bool status;
  final int statusCode;
  final String message;

  CreateLeadResponse({
    required this.status,
    required this.statusCode,
    required this.message,
  });

  factory CreateLeadResponse.fromJson(Map<String, dynamic> json) {
    return CreateLeadResponse(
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
