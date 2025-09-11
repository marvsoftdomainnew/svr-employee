class AssignedServiceResponse {
  bool? status;
  int? statusCode;
  String? message;
  List<Data>? data;

  AssignedServiceResponse({this.status, this.statusCode, this.message, this.data});

  factory AssignedServiceResponse.fromJson(Map<String, dynamic> json) {
    return AssignedServiceResponse(
      status: json['status'],
      statusCode: json['statusCode'],
      message: json['message'],
      data: json['data'] != null
          ? List<Data>.from(json['data'].map((x) => Data.fromJson(x)))
          : [],
    );
  }

  Map<String, dynamic> toJson() => {
        'status': status,
        'statusCode': statusCode,
        'message': message,
        'data': data?.map((x) => x.toJson()).toList(),
      };
}

class Data {
  String? id;
  String? serviceId;
  String? userId;
  String? employeeId;
  String? rzrpayOrderId;
  String? amount;
  String? description;
  String? payMode;
  int? isPaymentDone; // JSON has 0 or 1
  String? verifiedAt;
  String? completedAt;
  String? cancelledAt;
  String? cancelledBy;
  String? reason;
  String? status;
  String? createdAt;
  String? updatedAt;
  User? user;
  Service? service;

  Data({
    this.id,
    this.serviceId,
    this.userId,
    this.employeeId,
    this.rzrpayOrderId,
    this.amount,
    this.description,
    this.payMode,
    this.isPaymentDone,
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

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      id: json['id'],
      serviceId: json['serviceId'],
      userId: json['userId'],
      employeeId: json['employeeId'],
      rzrpayOrderId: json['rzrpayOrderId'],
      amount: json['amount'],
      description: json['description'],
      payMode: json['payMode'],
      isPaymentDone: json['isPaymentDone'],
      verifiedAt: json['verified_at'],
      completedAt: json['completed_at'],
      cancelledAt: json['cancelled_at'],
      cancelledBy: json['cancelledBy'],
      reason: json['reason'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      user: json['user'] != null ? User.fromJson(json['user']) : null,
      service:
          json['service'] != null ? Service.fromJson(json['service']) : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'serviceId': serviceId,
        'userId': userId,
        'employeeId': employeeId,
        'rzrpayOrderId': rzrpayOrderId,
        'amount': amount,
        'description': description,
        'payMode': payMode,
        'isPaymentDone': isPaymentDone,
        'verified_at': verifiedAt,
        'completed_at': completedAt,
        'cancelled_at': cancelledAt,
        'cancelledBy': cancelledBy,
        'reason': reason,
        'status': status,
        'created_at': createdAt,
        'updated_at': updatedAt,
        'user': user?.toJson(),
        'service': service?.toJson(),
      };
}

class User {
  String? id;
  String? name;
  String? email;
  String? mobile;
  String? city;
  String? buildingName;
  String? landmark;
  String? pincode;
  String? address;
  String? image;
  String? emailVerifiedAt;
  int? isProfileComplete;
  String? status;
  String? createdAt;
  String? updatedAt;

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

  factory User.fromJson(Map<String, dynamic> json) => User(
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

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'mobile': mobile,
        'city': city,
        'buildingName': buildingName,
        'landmark': landmark,
        'pincode': pincode,
        'address': address,
        'image': image,
        'email_verified_at': emailVerifiedAt,
        'isProfileComplete': isProfileComplete,
        'status': status,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };
}

class Service {
  String? id;
  String? name;
  String? rate;
  String? description;
  String? status;
  String? createdAt;
  String? updatedAt;

  Service({
    this.id,
    this.name,
    this.rate,
    this.description,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory Service.fromJson(Map<String, dynamic> json) => Service(
        id: json['id'],
        name: json['name'],
        rate: json['rate'],
        description: json['description'],
        status: json['status'],
        createdAt: json['created_at'],
        updatedAt: json['updated_at'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'rate': rate,
        'description': description,
        'status': status,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };
}
