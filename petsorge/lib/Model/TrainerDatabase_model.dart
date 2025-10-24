class Trainer{
 final String name; 
 final String email;
 final String address; 
 final String state;  
 final String city; 
 final String userType;
  final String expertiseArea; 
   final String experience; 
    final String price; 
     final String profileImage; 
     final String certificate;   
 



 Trainer({
  required this.name,
  required this.email,
  required this.address,
  required this.state,
  required this.city,
  required this.userType,
  required this .expertiseArea,
  required this.experience,
  required this.price,
  required this.profileImage,
  required this.certificate
 });

 Map<String, dynamic> toMap() {
    return {
      "name": name,
      "email": email,
      "address": address,
      "state": state,
      "city": city,
      "userType":userType,
      "expertiseArea":expertiseArea,
      "experience":experience,
      "price":price,
      "profileImage":profileImage,
      "certificate":certificate,
    
    };
}}
