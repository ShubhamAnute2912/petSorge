class Doctor {
  final String name;
  final String specialty;
  final double rating;
  final String distance;
  final String image;

  Doctor({
    required this.name,
    required this.specialty,
    required this.rating,
    required this.distance,
    required this.image,
  });

  factory Doctor.fromMap(Map<String, dynamic> data) {
    return Doctor(
      name: data['name'],
      specialty: data['specialty'],
      rating: data['rating'],
      distance: data['distance'],
      image: data['image'],
    );
  }
}
