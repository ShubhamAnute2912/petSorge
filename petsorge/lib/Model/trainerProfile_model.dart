class TrainerProfileModel {
  String name;
  String email;
  String? address;
  // int experience;
  String sessionCharge;
  String availabilityDays;
  String about;
  String profileImage;
  String uid;
  // String certificate;
  // String city;
  // String expertiseArea;
  // int price;
  // String state;


  TrainerProfileModel ({
    required this.name,
    required this.email,
    required this.uid,
    this.address,
    // required this.experience,
    required this.sessionCharge,
    required this.availabilityDays,
    required this.about,
    required this.profileImage,
    // required this.certificate,
    // required this.city,
    // required this.expertiseArea,
    // required this.price,
    // required this.state
  });

  Map<String, dynamic> toMap() {
  return {
    'name': name,
    'email': email,
    'uid': uid,
    'address': address,
    'sessionCharge': sessionCharge,
    'availabilityDays': availabilityDays,
    'about': about,
    'profileImageUrl': profileImage,
  };
}
}