class CompleteServiceResponse {
  final bool status;
  final int statusCode;
  final String message;

  CompleteServiceResponse({
    required this.status,
    required this.statusCode,
    required this.message,
  });

  factory CompleteServiceResponse.fromJson(Map<String, dynamic> json) {
    return CompleteServiceResponse(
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
