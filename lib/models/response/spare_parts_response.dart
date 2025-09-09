class SparePartResponse {
  final bool status;
  final int statusCode;
  final String message;
  final List<SparePart> data;

  SparePartResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory SparePartResponse.fromJson(Map<String, dynamic> json) {
    return SparePartResponse(
      status: json['status'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? List<SparePart>.from(json['data'].map((x) => SparePart.fromJson(x)))
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'statusCode': statusCode,
      'message': message,
      'data': data.map((x) => x.toJson()).toList(),
    };
  }
}

class SparePart {
  final String id;
  final String categoryId;
  final String name;
  final double salePrice;
  final double discount;
  final double gst;
  final String unit;
  final int freeService;
  final String? description;
  final String? warrantyId;
  final String? thumbnail;
  final String? features;
  final String? specifications;
  final String? faq;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;

  SparePart({
    required this.id,
    required this.categoryId,
    required this.name,
    required this.salePrice,
    required this.discount,
    required this.gst,
    required this.unit,
    required this.freeService,
    this.description,
    this.warrantyId,
    this.thumbnail,
    this.features,
    this.specifications,
    this.faq,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory SparePart.fromJson(Map<String, dynamic> json) {
    return SparePart(
      id: json['id'] ?? '',
      categoryId: json['categoryId'] ?? '',
      name: json['name'] ?? '',
      salePrice: double.tryParse(json['salePrice'] ?? '0') ?? 0,
      discount: double.tryParse(json['discount'] ?? '0') ?? 0,
      gst: double.tryParse(json['gst'] ?? '0') ?? 0,
      unit: json['unit'] ?? '',
      freeService: json['freeService'] ?? 0,
      description: json['description'],
      warrantyId: json['warrantyId'],
      thumbnail: json['thumbnail'],
      features: json['features'],
      specifications: json['specifications'],
      faq: json['faq'],
      status: json['status'] ?? '',
      createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updated_at'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'categoryId': categoryId,
      'name': name,
      'salePrice': salePrice.toStringAsFixed(2),
      'discount': discount.toStringAsFixed(2),
      'gst': gst.toStringAsFixed(2),
      'unit': unit,
      'freeService': freeService,
      'description': description,
      'warrantyId': warrantyId,
      'thumbnail': thumbnail,
      'features': features,
      'specifications': specifications,
      'faq': faq,
      'status': status,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
