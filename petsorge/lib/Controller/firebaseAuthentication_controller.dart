import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:superx/Extra/Dialogue.dart';
import 'package:superx/Model/FirebaseAuthentication_Model.dart';
import 'package:superx/View/AccommodatorHomeScreen_View.dart';
import 'package:superx/View/DoctorHomeScreen_View.dart';
import 'package:superx/View/TrainerHomeScreen_View.dart';
import 'package:superx/View/petParentDashboard_View.dart';



class AuthController {
  static final AuthModel _authModel = AuthModel();
   static String? userEmail;
  

  Future<UserCredential> handleSignUp(String email, String password) async {
    if (email.isEmpty || password.isEmpty) {
      throw Exception("Email or password cannot be empty");
    }
   UserCredential userCredential= await _authModel.signUp(email, password);
    
  return userCredential;
  }

  Future<void> handleLogin(String email, String password) async {
    if (email.isEmpty || password.isEmpty) {
      throw Exception("Email or password cannot be empty");
    }
    //userEmail=userCredential.user!.email!;
  
    UserCredential userCredential=await _authModel.login(email, password);
     userEmail=userCredential.user!.email!;
       log(userEmail!);
  }

  static Future<void> handleLogout() async {
    await _authModel.logout();
  }

  User? getuserinfo(){
  return FirebaseAuth.instance.currentUser;
 
  }


  FirebaseFirestore firebaseFirestore=FirebaseFirestore.instance;

  Future<void>getUserTypeNavigation({required BuildContext context})async{
    final trainerEmail= await firebaseFirestore.collection("Trainers").where("email", isEqualTo: userEmail).get();
    final doctorEmail= await firebaseFirestore.collection("Doctors").where("email", isEqualTo: userEmail).get();
    final accEmail= await firebaseFirestore.collection("Accommodators").where("email", isEqualTo: userEmail).get();
    final parentEmail= await firebaseFirestore.collection("Parents").where("email", isEqualTo: userEmail).get();
    if(trainerEmail.docs.isNotEmpty){
      Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context)=>trainerHomeScreenPage()),(route)=>false);
      
      }
      
    else if(doctorEmail.docs.isNotEmpty){
      Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context)=>DoctorHomeScreen()),(route)=>false);
      }
      else if(accEmail.docs.isNotEmpty){
      Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context)=>AccommodatorHomeScreenPage()),(route)=>false);
      }else if(parentEmail.docs.isNotEmpty){
      Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context)=>PetParentHomeScreen()),(route)=>false);
      }else{
      
      }
  }
}
