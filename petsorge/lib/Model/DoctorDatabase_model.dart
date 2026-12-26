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
  bool? isVerified;
  String? id;

  Doctor({
    required this.name,
    this.id,
    required this.email,
    required this.password,
    required this.address,
    required this.state,
    this.isVerified,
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
      "isVerified": isVerified,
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

  factory Doctor.fromMap(Map<String, dynamic> data, String docId) {
    return Doctor(
       email:data['email'],
       address:data['address'],
       state:  data['state'],
        city:data['city'],
        clinicName:data['clinicName'],
        certificate:data['certificate'],
        userType:"Doctor",
        password:data["password"],
      id: docId,
      name: data['name'] ?? '',
      specialization: data['specialization'] ?? '',
      experienceYears: data['experienceYears']?.toString() ?? '',
      registrationId: data['registrationId'] ?? '',
      profileImage: data['profileImageUrl'] ?? '',
      isVerified: data['isVerified'] ?? false, // ✅ default false if missing
    );
  
}
}
