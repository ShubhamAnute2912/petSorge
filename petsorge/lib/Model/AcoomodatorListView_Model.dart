class AccommodatorListViewModel {
  final String name;
  final String type;
  final double rating;
  final String distance;
  final String image;

  AccommodatorListViewModel({
    required this.name,
    required this.type,
    required this.rating,
    required this.distance,
    required this.image,
  });

  // Ready for Firebase / API parsing
  factory AccommodatorListViewModel.fromMap(Map<String, dynamic> data) {
    return AccommodatorListViewModel(
      name: data['name'] ?? '',
      type: data['type'] ?? '',
      rating: (data['rating'] ?? 0).toDouble(),
      distance: data['distance'] ?? '',
      image: data['image'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "name": name,
      "type": type,
      "rating": rating,
      "distance": distance,
      "image": image,
    };
  }
}
