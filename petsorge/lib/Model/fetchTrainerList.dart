class fetchTrainerList {
  final String name;
  final String specialty;
  final String userType;
 
  final double rating;
  final double distance;
  final String experienceYears;
  final String uId;
  final String price;
  final String city;
  final String profileImageUrl;

  fetchTrainerList({
    required this.userType,
    required this.city,
    required this.name,
    required this.uId,
    required this.specialty,
    required this.profileImageUrl,
    required this.rating,
    required this.distance,
    required this.experienceYears,
    required this.price,
  });
}
