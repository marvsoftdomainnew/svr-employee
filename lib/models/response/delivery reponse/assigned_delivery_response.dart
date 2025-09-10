class AssignedDeliveryResponse {
  final bool status;
  final int statusCode;
  final String message;
  final List<AssignedDeliveryData> data;

  AssignedDeliveryResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory AssignedDeliveryResponse.fromJson(Map<String, dynamic> json) {
    return AssignedDeliveryResponse(
      status: json['status'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
      data:
          (json['data'] as List<dynamic>?)
              ?.map((e) => AssignedDeliveryData.fromJson(e))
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

class AssignedDeliveryData {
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
  final OrderData? order;

  AssignedDeliveryData({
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
    this.order,
  });
  AssignedDeliveryData copyWith({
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
    return AssignedDeliveryData(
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

  factory AssignedDeliveryData.fromJson(Map<String, dynamic> json) {
    return AssignedDeliveryData(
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
      order: json['order'] != null ? OrderData.fromJson(json['order']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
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
      'order': order?.toJson(),
    };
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
    );
  }

  Map<String, dynamic> toJson() {
    return {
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
    };
  }
}
