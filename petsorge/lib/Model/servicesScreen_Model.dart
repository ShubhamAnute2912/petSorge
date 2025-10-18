class DoctorModel {
  final String name;
  final String specialty;
  final double rating;
  final String distance;
  final String image;

  DoctorModel({
    required this.name,
    required this.specialty,
    required this.rating,
    required this.distance,
    required this.image,
  });

  // 🔹 Future ready: can easily connect with Firebase or APIs
  factory DoctorModel.fromMap(Map<String, dynamic> data) {
    return DoctorModel(
      name: data['name'],
      specialty: data['specialty'],
      rating: data['rating'],
      distance: data['distance'],
      image: data['image'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'specialty': specialty,
      'rating': rating,
      'distance': distance,
      'image': image,
    };
  }
}
