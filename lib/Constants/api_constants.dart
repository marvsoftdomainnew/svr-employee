class ApiConstants {
  // Base URL
  static const String baseUrl =
      "https://darkturquoise-trout-636237.hostingersite.com/api/v1";
  static const String imageurl =
      "https://darkturquoise-trout-636237.hostingersite.com/storage/";
  static const String loginUrl = "$baseUrl/employee/login";
  static const String profileUrl = "$baseUrl/employee/profile";
  static const String getServicesUrl = "$baseUrl/employee/services";
  static const String getSparePartsUrl =
      "$baseUrl/employee/service/get-spare-parts";
  static const String addToCartUrl = "$baseUrl/employee/service/add-to-cart";
  static const String getcartproductsUrl = "$baseUrl/employee/service/cart";
  static const String removeFromCartUrl =
      "$baseUrl/employee/service/cart/remove-from-cart";
  static String sendOtpUrl(String userId) =>
      "$baseUrl/employee/service/booking/send-otp/$userId";
  static String verifyOtpUrl(String id) =>
      "$baseUrl/employee/service/verify-booking/$id";
  static const String getAssignedDeliveriesUrl = "$baseUrl/employee/delivery";
  static const String deliveryPickupUrl = "$baseUrl/employee/delivery/pickup";
  static const String updateCartQuantityUrl =
      "$baseUrl/employee/service/cart/update-quantity";
  static const String assignedDeliveriedetailsUrl =
      "$baseUrl/employee/delivery";
  static String senddeliveryOtpUrl(String userId) =>
      "$baseUrl/employee/service/booking/send-otp/$userId";
  static String completedeliveryUrl(String deliveryId) =>
      "$baseUrl/employee/delivery/complete/$deliveryId";
  static String completeserviceUrl(String id) =>
      "$baseUrl/employee/service/complete-booking/$id";
  static const String leadgenrationUrl =
      "$baseUrl/employee/offline-lead/create";
  static const String leadlistUrl = "$baseUrl/employee/offline-lead";
  static const String registerWarrantyUrl =
      "$baseUrl/employee/delivery/warranty-registration";
  static String serviceplaceorderUrl(String serviceid) =>
      "$baseUrl/employee/service/cart/place-order/$serviceid";
}
