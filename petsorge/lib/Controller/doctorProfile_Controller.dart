import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:superx/Model/doctorProfile_model.dart';
import 'package:superx/View/userProfileFetch.dart';

class DoctorProfileController {
  final formKey = GlobalKey<FormState>();
  FetchuserProfile fetchuserProfile = FetchuserProfile();

  DoctorprofileModel? doctor;

  Future<void> loadDoctorData() async {
    try {
      await fetchuserProfile.userInfo();

      if (fetchuserProfile.userData.isEmpty) {
        log("No user data found!");
        return;
      }

      var userProfile = fetchuserProfile.userData[0];
      log("Doctor Name: ${userProfile.name}");
      log("Doctor UID: ${userProfile.uid}");

      doctor = DoctorprofileModel(
        name: userProfile.name,
        email: userProfile.email,
        // profileImageUrl: userProfile.profileImage,
        address: userProfile.address!,
        city: "Mumbai",
        clinicName: "PetCare Clinic",
        experienceYears: "5",
        registrationId: "REG12345",
        specialization: "Veterinary Medicine",
        state: "Maharashtra",
      );
    } catch (e) {
      log("Error loading doctor data: $e");
    }
  }

  Future<void> saveProfile(BuildContext context) async {
    try {
      final uid = fetchuserProfile.userData[0].uid;
      final data = doctor!.toMap();

      await FirebaseFirestore.instance
          .collection('Doctors')
          .doc(uid)
          .update(data);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Profile updated successfully!")),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error updating profile: $e")),
      );
    }
  }
}
