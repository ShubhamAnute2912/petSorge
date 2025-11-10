class fetchAccommodatorList {
  
  final String name;
  final String type; // Boarding, Daycare, etc.
  final String imageUrl;
  //final String description;
  final String experienceYears;
  //final double pricePerNight;
  final double distance; // in km
  final double rating;
  final String uId;
  final String city;
  final List<String> availableDays;
  final List<String> availableTimes;
  final bool isVerified;

  fetchAccommodatorList({
    
    required this.name,
    required this.city,
    required this.uId,
    required this.isVerified,
    required this.type,
    required this.imageUrl,
    required this.experienceYears,
    required this.distance,
    required this.rating,
    required this.availableDays,
    required this.availableTimes,
  });
}
