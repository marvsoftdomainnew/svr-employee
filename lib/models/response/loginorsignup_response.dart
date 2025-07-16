class LoginResponse {
  final bool status;
  final int statusCode;
  final String message;
  final LoginData data;

  LoginResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      status: json['status'],
      statusCode: json['statusCode'],
      message: json['message'],
      data: LoginData.fromJson(json['data']),
    );
  }
}

class LoginData {
  final String token;
  final Employee employee;

  LoginData({required this.token, required this.employee});

  factory LoginData.fromJson(Map<String, dynamic> json) {
    return LoginData(
      token: json['token'],
      employee: Employee.fromJson(json['employee']),
    );
  }
}

class Employee {
  final String id;
  final String employeeId;
  final String designationId;
  final String name;
  final String gender;
  final String email;
  final String mobile;
  final String alternateMobile;
  final String address;
  final String pincode;
  final String? image;
  final String status;
  final String createdAt;
  final String updatedAt;

  Employee({
    required this.id,
    required this.employeeId,
    required this.designationId,
    required this.name,
    required this.gender,
    required this.email,
    required this.mobile,
    required this.alternateMobile,
    required this.address,
    required this.pincode,
    this.image,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      id: json['id'],
      employeeId: json['employeeId'],
      designationId: json['designationId'],
      name: json['name'],
      gender: json['gender'],
      email: json['email'],
      mobile: json['mobile'],
      alternateMobile: json['alternateMobile'],
      address: json['address'],
      pincode: json['pincode'],
      image: json['image'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  /// ✅ Add this to fix jsonEncode crash
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'employeeId': employeeId,
      'designationId': designationId,
      'name': name,
      'gender': gender,
      'email': email,
      'mobile': mobile,
      'alternateMobile': alternateMobile,
      'address': address,
      'pincode': pincode,
      'image': image,
      'status': status,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
