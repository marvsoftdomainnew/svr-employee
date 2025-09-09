class SparePartAddtocartRequest {
  final String bookingId;
  final String userId;

  SparePartAddtocartRequest({
    required this.bookingId,
    required this.userId,
  });

  Map<String, dynamic> toJson() {
    return {
      "bookingId": bookingId,
      "userId": userId,
    };
  }
}
