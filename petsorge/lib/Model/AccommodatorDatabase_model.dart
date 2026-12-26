class Accommodator {
  
  final String email;
  final String accName;
  final String password;
  final String experience;
  final String address;
  final String availableServices;
  final String maxPetsAllowed;
  final List<String> availableTimeSlots;
  final bool provideFood;
  final bool spaceAvailable;
  final bool isVerified;
  final bool acAvailable;
  final bool homeVisitAvailable;
  final bool cctvAvailable;
  final String? profileImageUrl;
  final String? facilityImageUrl;
  final String userType;
  final String city;

  Accommodator({
    required this.email,
    required this.city,
    required this.isVerified,
    required this.userType,
    required this.accName,
    required this.password,
    required this.address,
    required this.experience,
    required this.availableServices,
    required this.maxPetsAllowed,
    required this.availableTimeSlots,
    required this.provideFood,
    required this.spaceAvailable,
    required this.acAvailable,
    required this.homeVisitAvailable,
    required this.cctvAvailable,
    required this.profileImageUrl,
    required this.facilityImageUrl,
  });

  Map<String, dynamic> toMap(){
    return {
      "email": email,
      "name":accName,
      "city":city??"Pune",
      "password": password,
      "experience": experience,
      "isVerified": isVerified,
      "address": address,
      "availableServices": availableServices,
      "maxPetsAllowed": maxPetsAllowed,
      "availableTimeSlots": availableTimeSlots,
      "provideFood": provideFood,
      "spaceAvailable": spaceAvailable,
      "acAvailable": acAvailable,
      "homeVisitAvailable": homeVisitAvailable,
      "cctvAvailable": cctvAvailable,
      "profileImageUrl": profileImageUrl,
      "facilityImageUrl": facilityImageUrl,
      "userType":"Accommodator"
    };
  }
}
