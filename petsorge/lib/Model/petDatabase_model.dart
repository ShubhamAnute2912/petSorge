import 'package:flutter/material.dart';

class Pet{

String name;
String type;
String? id;
String breed;
DateTime dateOfBirthday;
String gender;
String weight;
String foodPreference;
String profileImage;

Pet({
  required this.name,
  this.id,
  required this.breed,
  required this.dateOfBirthday,
  required this.gender,
  required this.type,
  required this.weight,
  required this.foodPreference,
  required this.profileImage,
 });
 Map<String, dynamic> toMap() {
    return {
      "name": name,
      "breed": breed,
      "gender": gender,
      "dateOfBirthday": dateOfBirthday,
      "type": type,
      "weight":weight,
      "foodPreference":foodPreference,
       "profileImage":profileImage,
    };}

    factory Pet.fromMap(Map<String, dynamic> data, String id) {
    return Pet(
      dateOfBirthday:data["dateOfBirthday"],
      foodPreference:data['foodPreference'],
      profileImage:data['profileImage'],
      id:id,      
      weight:data['weight'],
      gender:data['gender'],
      breed:data['breed'],
      name: data['name'] ?? '',
      type: data['type'] ?? '',
    );
  }
}