class WarentyRegistrationResponse {
  final bool status;
  final int statusCode;
  final String message;

  WarentyRegistrationResponse({
    required this.status,
    required this.statusCode,
    required this.message,
  });

  factory WarentyRegistrationResponse.fromJson(Map<String, dynamic> json) {
    return WarentyRegistrationResponse(
      status: json['status'] as bool,
      statusCode: json['statusCode'] as int,
      message: json['message'] as String,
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
