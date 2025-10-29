class Doctor {
  final String name; 
 final String email;
 final String address; 
 final String state;  
 final String city; 
 final String userType;
  final String password;
  final String specialization;
  final String clinicName;
  final String registrationId;
  final String experienceYears;
  final String profileImage;
  final String certificate;

  Doctor({
    required this.name,
    required this.email,
    required this.password,
    required this.address,
    required this.state,
    required this.city,
    required this.userType,
    required this.specialization,
    required this.clinicName,
    required this.registrationId,
    required this.experienceYears,
    required this.profileImage,
    required this.certificate,
  });

  Map<String, dynamic> toMap() {
    return {
      "name": name,
      "email": email,
      "address": address,
      "state": state,
      "city": city,
      "password": password,
      "specialization": specialization,
      "clinicName": clinicName,
      "registrationId": registrationId,
      "experienceYears": experienceYears,
      "profileImage": profileImage,
      "certificateUrl": certificate,
      "userType": "Doctor"
    };
  }
}
