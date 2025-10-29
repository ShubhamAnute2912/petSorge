import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:superx/Model/accommodatorProfile_model.dart';
import 'package:superx/View/userProfileFetch.dart';

class AccommodatorProfileController {
  final formKey = GlobalKey<FormState>();
  FetchuserProfile fetchuserProfile = FetchuserProfile();

  AccommodatorprofileModel? accommodator;

  /// Load data from user profile fetch
  Future<void> loadAccommodatorData() async {
    try {
      await fetchuserProfile.userInfo();

      if (fetchuserProfile.userData.isEmpty) {
        log("❌ No user data found!");
        return;
      }

      var userProfile = fetchuserProfile.userData[0];
      log("✅ Accommodator Name: ${userProfile.name}");
      log("✅ Accommodator UID: ${userProfile.uid}");

      // Handle missing image field safely
      final profileImageUrl =
          (userProfile.profileImage != null && userProfile.profileImage.isNotEmpty)
              ? userProfile.profileImage
              : "";

      accommodator = AccommodatorprofileModel(
        name: userProfile.name,
        email: userProfile.email,
        experience: "2 Years",
        maxPetsAllowed: "3",
        profileImageUrl: profileImageUrl,
        userType: "Accommodator",
      );
    } catch (e, st) {
      log("❌ Error loading accommodator data: $e\n$st");
    }
  }

  /// Save updates to Firestore
  Future<void> saveProfile(BuildContext context) async {
    try {
      final uid = fetchuserProfile.userData[0].uid;
      final data = accommodator!.toMap();

      await FirebaseFirestore.instance
          .collection('Accommodators')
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
