class AddToServiceCartResponse {
  final bool status;
  final int statusCode;
  final String message;

  AddToServiceCartResponse({
    required this.status,
    required this.statusCode,
    required this.message,
  });

  factory AddToServiceCartResponse.fromJson(Map<String, dynamic> json) {
    return AddToServiceCartResponse(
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
