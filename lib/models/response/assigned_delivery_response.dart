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
      data: (json['data'] as List<dynamic>?)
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
  final String? deliveredAt;
  final String status;
  final String createdAt;
  final String updatedAt;

  AssignedDeliveryData({
    required this.id,
    required this.orderId,
    required this.employeeId,
    required this.deliveryDate,
    this.deliveredAt,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory AssignedDeliveryData.fromJson(Map<String, dynamic> json) {
    return AssignedDeliveryData(
      id: json['id'] ?? '',
      orderId: json['orderId'] ?? '',
      employeeId: json['employeeId'] ?? '',
      deliveryDate: json['deliveryDate'] ?? '',
      deliveredAt: json['delivered_at'],
      status: json['status'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'orderId': orderId,
      'employeeId': employeeId,
      'deliveryDate': deliveryDate,
      'delivered_at': deliveredAt,
      'status': status,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  // ✅ Ye ek hi method sab solve karega
  AssignedDeliveryData copyWith({
    String? status,
  }) {
    return AssignedDeliveryData(
      id: id,
      orderId: orderId,
      employeeId: employeeId,
      deliveryDate: deliveryDate,
      deliveredAt: deliveredAt,
      status: status ?? this.status,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
