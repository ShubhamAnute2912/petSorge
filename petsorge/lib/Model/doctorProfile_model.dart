class DoctorprofileModel {

  String name;
  String? address;
  String city;
  String clinicName;
  String email;
  String experienceYears;
  // String profileImageUrl;
  String registrationId;
  String specialization;
  String state;

  DoctorprofileModel({
    this.address,
    required this.city,
    required this.clinicName,
    required this.email,
    required this.experienceYears,
    required this.name,
    // required this.profileImageUrl,
    required this.registrationId,
    required this.specialization,
    required this.state
  });


  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'address': address,
      'city': city,
      'clinicName': clinicName,
      'email': email,
      'experienceYears': experienceYears,
      // 'profileImageUrl': profileImageUrl,
      'registrationId': registrationId,
      'specialization': specialization,
      'state': state,
    };
  }

}