class CartSparePartResponse {
  final bool status;
  final int statusCode;
  final String message;
  final List<CartItem> data;

  CartSparePartResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory CartSparePartResponse.fromJson(Map<String, dynamic> json) {
    return CartSparePartResponse(
      status: json['status'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>?)
              ?.map((e) => CartItem.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class CartItem {
  final String id;
  final String bookingId;
  final String employeeId;
  final String userId;
  final String productId;
  final int quantity;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Booking booking;
  final Product product;

  CartItem({
    required this.id,
    required this.bookingId,
    required this.employeeId,
    required this.userId,
    required this.productId,
    required this.quantity,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.booking,
    required this.product,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'] ?? '',
      bookingId: json['bookingId'] ?? '',
      employeeId: json['employeeId'] ?? '',
      userId: json['userId'] ?? '',
      productId: json['productId'] ?? '',
      quantity: json['quantity'] ?? 0,
      status: json['status'] ?? '',
      createdAt: DateTime.tryParse(json['created_at'] ?? '') ??
          DateTime.now(), // fallback to now if null
      updatedAt: DateTime.tryParse(json['updated_at'] ?? '') ?? DateTime.now(),
      booking: Booking.fromJson(json['booking'] ?? {}),
      product: Product.fromJson(json['product'] ?? {}),
    );
  }
}

class Booking {
  final String id;
  final String serviceId;
  final String userId;
  final String employeeId;
  final String rzrpayOrderId;
  final String amount;
  final String description;
  final String payMode;
  final int isPaymentDone;
  final String? verifiedAt;
  final String? completedAt;
  final String? cancelledAt;
  final String? cancelledBy;
  final String? reason;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;

  Booking({
    required this.id,
    required this.serviceId,
    required this.userId,
    required this.employeeId,
    required this.rzrpayOrderId,
    required this.amount,
    required this.description,
    required this.payMode,
    required this.isPaymentDone,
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
      id: json['id'] ?? '',
      serviceId: json['serviceId'] ?? '',
      userId: json['userId'] ?? '',
      employeeId: json['employeeId'] ?? '',
      rzrpayOrderId: json['rzrpayOrderId'] ?? '',
      amount: json['amount'] ?? '',
      description: json['description'] ?? '',
      payMode: json['payMode'] ?? '',
      isPaymentDone: json['isPaymentDone'] ?? 0,
      verifiedAt: json['verified_at'],
      completedAt: json['completed_at'],
      cancelledAt: json['cancelled_at'],
      cancelledBy: json['cancelledBy'],
      reason: json['reason'],
      status: json['status'] ?? '',
      createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updated_at'] ?? '') ?? DateTime.now(),
    );
  }
}

class Product {
  final String id;
  final String categoryId;
  final String name;
  final int minimumStock;
  final String slug;
  final String salePrice;
  final String discount;
  final String gst;
  final String unit;
  final String? description;
  final int freeService;
  final String? warrantyId;
  final String? thumbnail;
  final String? features;
  final String? specifications;
  final String? faqs;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;

  Product({
    required this.id,
    required this.categoryId,
    required this.name,
    required this.minimumStock,
    required this.slug,
    required this.salePrice,
    required this.discount,
    required this.gst,
    required this.unit,
    this.description,
    required this.freeService,
    this.warrantyId,
    this.thumbnail,
    this.features,
    this.specifications,
    this.faqs,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? '',
      categoryId: json['categoryId'] ?? '',
      name: json['name'] ?? '',
      minimumStock: json['minimumStock'] ?? 0,
      slug: json['slug'] ?? '',
      salePrice: json['salePrice'] ?? '0',
      discount: json['discount'] ?? '0',
      gst: json['gst'] ?? '0',
      unit: json['unit'] ?? '',
      description: json['description'],
      freeService: json['freeService'] ?? 0,
      warrantyId: json['warrantyId'],
      thumbnail: json['thumbnail'],
      features: json['features'],
      specifications: json['specifications'],
      faqs: json['faqs'],
      status: json['status'] ?? '',
      createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updated_at'] ?? '') ?? DateTime.now(),
    );
  }
}
