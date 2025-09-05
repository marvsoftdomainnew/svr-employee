class ApiConstants {
  // Base URL
  static const String baseUrl =
      "https://hotpink-beaver-970504.hostingersite.com/api/v1";

  static const String loginUrl = "$baseUrl/employee/login";
  static const String profileUrl = "$baseUrl/employee/profile";
  static const String getServicesUrl = "$baseUrl/employee/services";
  static String sendOtpUrl(String userId) => "$baseUrl/employee/service/booking/send-otp/$userId";
  static String verifyOtpUrl(String id) => "$baseUrl/employee/service/verify-booking/$id";
  static const String getAssignedDeliveriesUrl = "$baseUrl/employee/delivery";
  static const String deliveryPickupUrl = "$baseUrl/employee/delivery/pickup";

}
