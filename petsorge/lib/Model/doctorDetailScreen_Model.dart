class DoctorDetailScreenModel {
  final String name;
  final String specialization;
  final String imageUrl;
  final String experience;
  final String price;
  final String distance;
  final String about;
  final List<String> availableDays;
  final List<String> availableTimes;

  DoctorDetailScreenModel({
    required this.name,
    required this.specialization,
    required this.imageUrl,
    required this.experience,
    required this.price,
    required this.distance,
    required this.about,
    required this.availableDays,
    required this.availableTimes,
  });

  // For Firebase or API data parsing
  factory DoctorDetailScreenModel.fromMap(Map<String, dynamic> data) {
    return DoctorDetailScreenModel(
      name: data['name'] ?? '',
      specialization: data['specialization'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      experience: data['experience'] ?? '',
      price: data['price'] ?? '',
      distance: data['distance'] ?? '',
      about: data['about'] ?? '',
      availableDays: List<String>.from(data['availableDays'] ?? []),
      availableTimes: List<String>.from(data['availableTimes'] ?? []),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'specialization': specialization,
      'imageUrl': imageUrl,
      'experience': experience,
      'price': price,
      'distance': distance,
      'about': about,
      'availableDays': availableDays,
      'availableTimes': availableTimes,
    };
  }
}
