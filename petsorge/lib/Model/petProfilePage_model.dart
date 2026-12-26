import 'package:cloud_firestore/cloud_firestore.dart';

class PetModel {
  final String id;
  final String name;
  final String type;
  final String breed;
  final String gender;
  final String weight;
  final String foodPreference;
  final String profileImage;
  final DateTime dateOfBirthday;

  PetModel({
    required this.id,
    required this.name,
    required this.type,
    required this.breed,
    required this.gender,
    required this.weight,
    required this.foodPreference,
    required this.profileImage,
    required this.dateOfBirthday,
  });

  factory PetModel.fromMap(String id, Map<String, dynamic> data) {
    return PetModel(
      id: id,
      name: data['name'] ?? '',
      type: data['type'] ?? '',
      breed: data['breed'] ?? '',
      gender: data['gender'] ?? '',
      weight: data['weight'] ?? '',
      foodPreference: data['foodPreference'] ?? '',
      profileImage: data['profileImage'] ?? '',
      dateOfBirthday:
          (data['dateOfBirthday'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() => {
        'name': name,
        'type': type,
        'breed': breed,
        'gender': gender,
        'weight': weight,
        'foodPreference': foodPreference,
        'profileImage': profileImage,
        'dateOfBirthday': dateOfBirthday,
      };
}
