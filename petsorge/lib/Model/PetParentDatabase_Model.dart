class Parent{
 final String name; 
 final String email;
 final String address; 
 final String state;  
 final String city; 
 final String userType;
 final String parentProfileImage;

 Parent({
  required this.name,
  required this.email,
  required this.address,
  required this.state,
  required this.city,
  required this.userType,
  required this.parentProfileImage,
});
 Map<String, dynamic> toMap() {
    return {
      "name": name,
      "email": email,
      "address": address,
      "state": state,
      "city": city,
      "userType":userType,
      "parentProfileImage":parentProfileImage,
    };}

}