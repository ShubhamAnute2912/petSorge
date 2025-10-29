import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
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
    log("${userProfile.uid}");

    trainer = TrainerProfileModel(
      // city: userProfile.c,
      profileImage:userProfile.profileImage,
      // certificate: userProfile.,
      name: userProfile.name,
      uid: userProfile.uid,
      email: userProfile.email,
      address: userProfile.address,
      // experience: userProfile.,
      sessionCharge: "₹800/session",
      availabilityDays: "Mon - Sat",
      about: "Certified dog trainer specializing in obedience and agility training.",
    );
  }

  Future<void> saveProfile(BuildContext context) async {
  try {
    final uid = trainer!.uid;
    final data = trainer!.toMap(); // assuming your model has toJson()
    await FirebaseFirestore.instance
        .collection('Trainers')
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