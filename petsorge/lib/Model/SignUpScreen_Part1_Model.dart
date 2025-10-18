class SignUpModel1 {
  String fullName;
  String username;
  String city;
  String state;
  String userType;

  SignUpModel1({
    required this.fullName,
    required this.username,
    required this.city,
    required this.state,
    required this.userType,
  });

  // 🔹 Converts data into a Map (for Firebase or APIs)
  Map<String, dynamic> toMap() {
    return {
      'fullName': fullName,
      'username': username,
      'city': city,
      'state': state,
      'userType': userType,
    };
  }

  // 🔹 Converts a Map back to SignUpModel1 (useful for fetching from DB)
  factory SignUpModel1.fromMap(Map<String, dynamic> map) {
    return SignUpModel1(
      fullName: map['fullName'] ?? '',
      username: map['username'] ?? '',
      city: map['city'] ?? '',
      state: map['state'] ?? '',
      userType: map['userType'] ?? '',
    );
  }
}
