class ServiceRequestResponse {
  final bool? status;
  final int? statusCode;
  final String? message;
  final List<ServiceRequest>? data;

  ServiceRequestResponse({
    this.status,
    this.statusCode,
    this.message,
    this.data,
  });

  factory ServiceRequestResponse.fromJson(Map<String, dynamic> json) {
    return ServiceRequestResponse(
      status: json['status'],
      statusCode: json['statusCode'],
      message: json['message'],
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => ServiceRequest.fromJson(e))
          .toList(),
    );
  }
}

class ServiceRequest {
  final String? id;
  final String? serviceId;
  final String? userId;
  final String? employeeId;
  final String? description;
  final String? verifiedAt;
  final String? completedAt;
  final String? cancelledAt;
  final String? cancelledBy;
  final String? reason;
  final String? status;
  final String? createdAt;
  final String? updatedAt;
  final User? user;
  final Service? service;

  ServiceRequest({
    this.id,
    this.serviceId,
    this.userId,
    this.employeeId,
    this.description,
    this.verifiedAt,
    this.completedAt,
    this.cancelledAt,
    this.cancelledBy,
    this.reason,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.user,
    this.service,
  });

  factory ServiceRequest.fromJson(Map<String, dynamic> json) {
    return ServiceRequest(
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
      user: json['user'] != null ? User.fromJson(json['user']) : null,
      service: json['service'] != null ? Service.fromJson(json['service']) : null,
    );
  }
}

class User {
  final String? id;
  final String? name;
  final String? email;
  final String? mobile;
  final String? city;
  final String? buildingName;
  final String? landmark;
  final String? pincode;
  final String? address;
  final String? image;
  final String? emailVerifiedAt;
  final int? isProfileComplete;
  final String? status;
  final String? createdAt;
  final String? updatedAt;

  User({
    this.id,
    this.name,
    this.email,
    this.mobile,
    this.city,
    this.buildingName,
    this.landmark,
    this.pincode,
    this.address,
    this.image,
    this.emailVerifiedAt,
    this.isProfileComplete,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      mobile: json['mobile'],
      city: json['city'],
      buildingName: json['buildingName'],
      landmark: json['landmark'],
      pincode: json['pincode'],
      address: json['address'],
      image: json['image'],
      emailVerifiedAt: json['email_verified_at'],
      isProfileComplete: json['isProfileComplete'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}
class Service {
  final String? id;
  final String? name;
  final String? rate;
  final String? description;
  final String? status;
  final String? createdAt;
  final String? updatedAt;

  Service({
    this.id,
    this.name,
    this.rate,
    this.description,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory Service.fromJson(Map<String, dynamic> json) {
    return Service(
      id: json['id'],
      name: json['name'],
      rate: json['rate'],
      description: json['description'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}
