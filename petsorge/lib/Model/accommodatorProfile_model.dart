class AccommodatorprofileModel {
  String name;
  String email;
  String experience;
  String profileImageUrl;
  String maxPetsAllowed;
  String userType;

  AccommodatorprofileModel({
    required this.email,
    required this.experience,
    required this.maxPetsAllowed,
    required this.name,
    required this.profileImageUrl,
    required this.userType
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'experience': experience,
      'profileImageUrl': profileImageUrl,
      'maxPetsAllowed': maxPetsAllowed,
      'userType': userType,
    };
  }
}