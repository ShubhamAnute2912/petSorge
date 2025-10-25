class Accommodator {
  final String id;
  final String name;
  final String type; // Boarding, Daycare, etc.
  final String imageUrl;
  final String description;
  final int experienceYears;
  final double pricePerNight;
  final double distance; // in km
  final double rating;
  final List<String> availableDays;
  final List<String> availableTimes;

  Accommodator({
    required this.id,
    required this.name,
    required this.type,
    required this.imageUrl,
    required this.description,
    required this.experienceYears,
    required this.pricePerNight,
    required this.distance,
    required this.rating,
    required this.availableDays,
    required this.availableTimes,
  });
}
