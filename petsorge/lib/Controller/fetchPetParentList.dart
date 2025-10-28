import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:superx/Controller/firebaseAuthentication_controller.dart';
import 'package:superx/Model/fetchParent_Model.dart';

class Fetchpetparentlist {

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

   List<fetchParents> parents=[];
  
  Future<List<fetchParents>>fetchParent() async{
    try{
      AuthController authController=AuthController();
      User? currentUser=authController.getuserinfo();
      String uId=currentUser!.uid;
      final parentSnapshot = await _firestore.collection('Parents').doc(uId).get();      
     

        fetchParents obj = fetchParents(
          address: parentSnapshot["address"], 
          email: parentSnapshot["email"], 
          name: parentSnapshot["name"], 
          parentName: parentSnapshot["parentName"], 
          parentUid: parentSnapshot.id, 
          profileImageUrl: parentSnapshot["profileImageUrl"], 
          userType: parentSnapshot["userType"]);

          parents =[obj];
          log("$obj");
          return parents;
    }
    catch(e){
      log("Error fetching parents: $e");
      return [];
    }
  }
}