class fetchTrainerList {
  final String name;
  final String specialty;
  final String imageUrl;
  final double rating;
  final double distance;
  final String experienceYears;
  final String uId;

  fetchTrainerList({
    required this.name,
    required this.uId,
    required this.specialty,
    required this.imageUrl,
    required this.rating,
    required this.distance,
    required this.experienceYears,
  });
}
