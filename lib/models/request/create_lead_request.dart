class CreateLeadRequest {
  final String subject;
  final String name;
  final String mobile;
  final String email;
  final String city;
  final String pincode;
  final String address;

  CreateLeadRequest({
    required this.subject,
    required this.name,
    required this.mobile,
    required this.email,
    required this.city,
    required this.pincode,
    required this.address,
  });

  factory CreateLeadRequest.fromJson(Map<String, dynamic> json) {
    return CreateLeadRequest(
      subject: json['subject'] ?? '',
      name: json['name'] ?? '',
      mobile: json['mobile'] ?? '',
      email: json['email'] ?? '',
      city: json['city'] ?? '',
      pincode: json['pincode'] ?? '',
      address: json['address'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'subject': subject,
      'name': name,
      'mobile': mobile,
      'email': email,
      // 'city': city,
      'pincode': pincode,
      'address': address,
    };
  }
}
