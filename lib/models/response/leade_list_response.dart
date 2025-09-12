class LeadsListResponse {
  final bool status;
  final int statusCode;
  final String message;
  final List<LeadData> data;

  LeadsListResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory LeadsListResponse.fromJson(Map<String, dynamic> json) {
    return LeadsListResponse(
      status: json['status'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>?)
              ?.map((e) => LeadData.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'statusCode': statusCode,
      'message': message,
      'data': data.map((e) => e.toJson()).toList(),
    };
  }
}

class LeadData {
  final String id;
  final String employeeId;
  final String subject;
  final String name;
  final String mobile;
  final String email;
  final String city;
  final String pincode;
  final String address;
  final String? remark;
  final String status;
  final String createdAt;
  final String updatedAt;

  LeadData({
    required this.id,
    required this.employeeId,
    required this.subject,
    required this.name,
    required this.mobile,
    required this.email,
    required this.city,
    required this.pincode,
    required this.address,
    this.remark,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory LeadData.fromJson(Map<String, dynamic> json) {
    return LeadData(
      id: json['id'] ?? '',
      employeeId: json['employeeId'] ?? '',
      subject: json['subject'] ?? '',
      name: json['name'] ?? '',
      mobile: json['mobile'] ?? '',
      email: json['email'] ?? '',
      city: json['city'] ?? '',
      pincode: json['pincode'] ?? '',
      address: json['address'] ?? '',
      remark: json['remark'],
      status: json['status'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'employeeId': employeeId,
      'subject': subject,
      'name': name,
      'mobile': mobile,
      'email': email,
      'city': city,
      'pincode': pincode,
      'address': address,
      'remark': remark,
      'status': status,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
