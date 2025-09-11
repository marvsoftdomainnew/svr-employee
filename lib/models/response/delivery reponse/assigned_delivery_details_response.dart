class AssignedDeliveryDetailResponse {
  final bool status;
  final int statusCode;
  final String message;
  final AssignedDeliveryDetailData data;

  AssignedDeliveryDetailResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory AssignedDeliveryDetailResponse.fromJson(Map<String, dynamic> json) {
    return AssignedDeliveryDetailResponse(
      status: json['status'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
      data: AssignedDeliveryDetailData.fromJson(json['data'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() => {
    'status': status,
    'statusCode': statusCode,
    'message': message,
    'data': data.toJson(),
  };

  /// 👉 copyWith added
  AssignedDeliveryDetailResponse copyWith({
    bool? status,
    int? statusCode,
    String? message,
    AssignedDeliveryDetailData? data,
  }) {
    return AssignedDeliveryDetailResponse(
      status: status ?? this.status,
      statusCode: statusCode ?? this.statusCode,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }
}

class AssignedDeliveryDetailData {
  final String id;
  final String orderId;
  final String employeeId;
  final String deliveryDate;
  final String? pickupAt;
  final String? deliveredAt;
  final String? cancelledAt;
  final String? reason;
  final String status;
  final String createdAt;
  final String updatedAt;
  final OrderData order;

  AssignedDeliveryDetailData({
    required this.id,
    required this.orderId,
    required this.employeeId,
    required this.deliveryDate,
    this.pickupAt,
    this.deliveredAt,
    this.cancelledAt,
    this.reason,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.order,
  });

  factory AssignedDeliveryDetailData.fromJson(Map<String, dynamic> json) {
    return AssignedDeliveryDetailData(
      id: json['id'] ?? '',
      orderId: json['orderId'] ?? '',
      employeeId: json['employeeId'] ?? '',
      deliveryDate: json['deliveryDate'] ?? '',
      pickupAt: json['pickup_at'],
      deliveredAt: json['delivered_at'],
      cancelledAt: json['cancelled_at'],
      reason: json['reason'],
      status: json['status'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      order: OrderData.fromJson(json['order'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'orderId': orderId,
    'employeeId': employeeId,
    'deliveryDate': deliveryDate,
    'pickup_at': pickupAt,
    'delivered_at': deliveredAt,
    'cancelled_at': cancelledAt,
    'reason': reason,
    'status': status,
    'created_at': createdAt,
    'updated_at': updatedAt,
    'order': order.toJson(),
  };

  /// 👉 copyWith added here
  AssignedDeliveryDetailData copyWith({
    String? id,
    String? orderId,
    String? employeeId,
    String? deliveryDate,
    String? pickupAt,
    String? deliveredAt,
    String? cancelledAt,
    String? reason,
    String? status,
    String? createdAt,
    String? updatedAt,
    OrderData? order,
  }) {
    return AssignedDeliveryDetailData(
      id: id ?? this.id,
      orderId: orderId ?? this.orderId,
      employeeId: employeeId ?? this.employeeId,
      deliveryDate: deliveryDate ?? this.deliveryDate,
      pickupAt: pickupAt ?? this.pickupAt,
      deliveredAt: deliveredAt ?? this.deliveredAt,
      cancelledAt: cancelledAt ?? this.cancelledAt,
      reason: reason ?? this.reason,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      order: order ?? this.order,
    );
  }
}

class OrderData {
  final String id;
  final String orderNo;
  final String rzrpayOrderId;
  final String orderType;
  final String userId;
  final String amount;
  final String payMode;
  final int isPaymentDone;
  final String? cancelledAt;
  final String? cancelledBy;
  final String? reason;
  final String status;
  final String createdAt;
  final String updatedAt;
  final UserData user;

  OrderData({
    required this.id,
    required this.orderNo,
    required this.rzrpayOrderId,
    required this.orderType,
    required this.userId,
    required this.amount,
    required this.payMode,
    required this.isPaymentDone,
    this.cancelledAt,
    this.cancelledBy,
    this.reason,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.user,
  });

  factory OrderData.fromJson(Map<String, dynamic> json) {
    return OrderData(
      id: json['id'] ?? '',
      orderNo: json['orderNo'] ?? '',
      rzrpayOrderId: json['rzrpayOrderId'] ?? '',
      orderType: json['orderType'] ?? '',
      userId: json['userId'] ?? '',
      amount: json['amount'] ?? '',
      payMode: json['payMode'] ?? '',
      isPaymentDone: json['isPaymentDone'] ?? 0,
      cancelledAt: json['cancelled_at'],
      cancelledBy: json['cancelledBy'],
      reason: json['reason'],
      status: json['status'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      user: UserData.fromJson(json['user'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'orderNo': orderNo,
    'rzrpayOrderId': rzrpayOrderId,
    'orderType': orderType,
    'userId': userId,
    'amount': amount,
    'payMode': payMode,
    'isPaymentDone': isPaymentDone,
    'cancelled_at': cancelledAt,
    'cancelledBy': cancelledBy,
    'reason': reason,
    'status': status,
    'created_at': createdAt,
    'updated_at': updatedAt,
    'user': user.toJson(),
  };
}

class UserData {
  final String id;
  final String name;
  final String email;
  final String mobile;
  final String city;
  final String buildingName;
  final String landmark;
  final String pincode;
  final String address;
  final String? image;
  final String? emailVerifiedAt;
  final int isProfileComplete;
  final String status;
  final String createdAt;
  final String updatedAt;

  UserData({
    required this.id,
    required this.name,
    required this.email,
    required this.mobile,
    required this.city,
    required this.buildingName,
    required this.landmark,
    required this.pincode,
    required this.address,
    this.image,
    this.emailVerifiedAt,
    required this.isProfileComplete,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      mobile: json['mobile'] ?? '',
      city: json['city'] ?? '',
      buildingName: json['buildingName'] ?? '',
      landmark: json['landmark'] ?? '',
      pincode: json['pincode'] ?? '',
      address: json['address'] ?? '',
      image: json['image'],
      emailVerifiedAt: json['email_verified_at'],
      isProfileComplete: json['isProfileComplete'] ?? 0,
      status: json['status'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }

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
