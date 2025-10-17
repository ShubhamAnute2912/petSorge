class BookingModel {
  final String petName;
  final String checkIn;
  final String checkOut;
  final String status;

  BookingModel({
    required this.petName,
    required this.checkIn,
    required this.checkOut,
    required this.status,
  });
}

class ReviewModel {
  final String reviewerName;
  final String comment;
  final int rating;

  ReviewModel({
    required this.reviewerName,
    required this.comment,
    required this.rating,
  });
}