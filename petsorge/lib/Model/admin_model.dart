// lib/models/admin_model.dart
import 'package:flutter/material.dart';

/// ===============================
/// DASHBOARD STATS MODEL
/// ===============================
class AdminStats {
  final int totalAccommodators;
  final int totalPetParents;
  final int totalTrainers;
  final int totalDoctors;
  final int totalBookings;

  AdminStats({
    required this.totalAccommodators,
    required this.totalPetParents,
    required this.totalTrainers,
    required this.totalDoctors,
    required this.totalBookings,
  });
}

/// ===============================
/// USER MODELS
/// ===============================

/// 🏠 Accommodator (Pet stay / boarding host)
class AccommodatorList {
  final String id;
  final String name;
  final String email;
  final String isVerified;
  final String rating;
  final String distance;
  final bool provideFood;
  final bool availableSpace;
  final String maxPetsAllowed; 
 // final String facilityImageUrl;
  final String availableTimeSlots;
  final String imageUrl;

  AccommodatorList({
    required this.id,
    required this.name,
    required this.email,
    required this.isVerified,
    required this.rating,
    required this.distance,
    required this.provideFood,
    required this.availableSpace,
    required this.maxPetsAllowed,
    //required this.facilityImageUrl,
    required this.availableTimeSlots,
    required this.imageUrl,
  });
}
/// 🩺 Doctor (Veterinarian)
class DoctorList {
  //final String id;
  final String name;
  final String email;
  final bool isVerified;
  final String specialization;
  final String experienceYears;
  final String registrationId;
  final String clinicName;
  final String profileImageUrl;
  final String rating;
  final String distance;
  final String id;
  //final String status; // ✅ added for admin approval / availability

  DoctorList({
   //required this.id,
    required this.name,
    required this.email,
    required this.specialization,
    required this.isVerified,
    required this.clinicName,
    required this.profileImageUrl,
    required this.experienceYears,
    required this.registrationId,
    required this.rating,
    required this.distance, 
    required this. id,
  });
}

/// 👨‍👩‍👧 Pet Parent (Customer)
class PetParentList {
  final String id;
  final String name;
  final String email;
  final String address;
  final  String parentProfileImage;
  final bool isVerified;

  PetParentList({
   required this.id,
    required this.name,
    required this.email,
    required this.address,
    required this.parentProfileImage,
    required this.isVerified, 
  });
}

/// 🐾 Trainer (Pet Trainer / Behavior Expert)
class TrainerList {
  final String id;
  final String name;
  final String email;
  final bool isVerified;
  final String address;
  final String profileImage;
  final String experience;
  final String expertiseArea; // ✅ added for admin control (Active/Pending)

  TrainerList({
    required this.id,
    required this.name,
    required this.email,
    required this.expertiseArea,
    required this.isVerified,
    required this.address,
    required this.profileImage,
    required this.experience,
  });
}