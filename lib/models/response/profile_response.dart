class EmployeeProfileResponse {
  final bool status;
  final int statusCode;
  final String message;
  final EmployeeData data;

  EmployeeProfileResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory EmployeeProfileResponse.fromJson(Map<String, dynamic> json) {
    return EmployeeProfileResponse(
      status: json['status'],
      statusCode: json['statusCode'],
      message: json['message'],
      data: EmployeeData.fromJson(json['data']),
    );
  }
}
class EmployeeData {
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
  final dynamic bankDetail;
  final List<Booking> booking;
  final Designation designation;

  EmployeeData({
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
    this.bankDetail,
    required this.booking,
    required this.designation,
  });

  factory EmployeeData.fromJson(Map<String, dynamic> json) {
    return EmployeeData(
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
      bankDetail: json['bank_detail'],
      booking: List<Booking>.from(json['booking'].map((x) => Booking.fromJson(x))),
      designation: Designation.fromJson(json['designation']),
    );
  }
}
class Booking {
  final String id;
  final String serviceId;
  final String userId;
  final String employeeId;
  final String description;
  final String? verifiedAt;
  final String? completedAt;
  final String? cancelledAt;
  final String? cancelledBy;
  final String? reason;
  final String status;
  final String createdAt;
  final String updatedAt;

  Booking({
    required this.id,
    required this.serviceId,
    required this.userId,
    required this.employeeId,
    required this.description,
    this.verifiedAt,
    this.completedAt,
    this.cancelledAt,
    this.cancelledBy,
    this.reason,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['id'],
      serviceId: json['serviceId'],
      userId: json['userId'],
      employeeId: json['employeeId'],
      description: json['description'],
      verifiedAt: json['verified_at'],
      completedAt: json['completed_at'],
      cancelledAt: json['cancelled_at'],
      cancelledBy: json['cancelledBy'],
      reason: json['reason'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}
class Designation {
  final String id;
  final String name;
  final String status;
  final String createdAt;
  final String updatedAt;

  Designation({
    required this.id,
    required this.name,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Designation.fromJson(Map<String, dynamic> json) {
    return Designation(
      id: json['id'],
      name: json['name'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}
