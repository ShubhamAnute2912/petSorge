import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:superx/Model/trainerProfile_model.dart';
import 'package:superx/View/userProfileFetch.dart';

class TrainerProfileController {
  final formKey = GlobalKey<FormState>();
  FetchuserProfile fetchuserProfile = FetchuserProfile();
  
  TrainerProfileModel? trainer; // ✅ nullable until data loads

  Future<void> loadTrainerData() async {
    await fetchuserProfile.userInfo(); // ✅ Fetch data first

    var userProfile = fetchuserProfile.userData[0]; 
    log("ttttttt${userProfile.name}");// ✅ Correct access

    trainer = TrainerProfileModel(
      img:userProfile.profileImage,
      name: userProfile.name,
      email: "hh",
      phone: "9876543210",
      address: userProfile.address,
      trainingType: "Obedience & Behaviour Training",
      experience: "3 years",
      sessionCharge: "₹800/session",
      availabilityDays: "Mon - Sat",
      about: "Certified dog trainer specializing in obedience and agility training.",
    );
  }

  void saveProfile(BuildContext context) {
    if (formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Trainer profile updated successfully!")),
      );
      Navigator.pop(context);
    }
  }
}