class ParentModel {
  final String id;
  final String name;
  final String email;
  final String address;
  final String state;
  final String city;
  final String userType;
  final String profilePageUrl;

  ParentModel({
    required this.id,
    required this.name,
    required this.email,
    required this.address,
    required this.state,
    required this.city,
    required this.userType,
    required this.profilePageUrl,
  });

  factory ParentModel.fromMap(String id, Map<String, dynamic> data) {
    return ParentModel(
      id: id,
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      address: data['address'] ?? '',
      state: data['state'] ?? '',
      city: data['city'] ?? '',
      userType: data['userType'] ?? '',
      profilePageUrl: data['profilePageUrl'] ?? '',
    );
  }

  Map<String, dynamic> toMap() => {
        'name': name,
        'email': email,
        'address': address,
        'state': state,
        'city': city,
        'userType': userType,
        'profilePageUrl': profilePageUrl,
      };
}
