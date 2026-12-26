// import 'dart:developer';

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:superx/Controller/firebaseAuthentication_controller.dart';
// import 'package:superx/View/UserProfile.dart';

// class FetchuserProfile{
  
//   final email=AuthController.userEmail;
//   List<Userprofile> userData=[];

// List<String> collection=["Doctors","Trainers","Accommodators","Parents"];
// FirebaseFirestore firebaseFirestore=FirebaseFirestore.instance;
// Future<String> getUserCollection() async {
//   for (int i = 0; i < collection.length; i++) {
//     final doc = await firebaseFirestore
//         .collection("Doctors")
//         .doc("doc1@gmail.com")
//         .get();
        
        
//     if (doc.exists) {
//       return collection[i]; // ✅ return only if found
//     }
//   }
  
//   return ""; // ✅ return empty only if none matched
// }

// Future<void>userInfo()async{
//  // String collection=await getUserCollection();
//     String userCollection = await getUserCollection();

//   if (userCollection.isEmpty) {
//     log("❌ No matching user collection found for: $email");
    
  
//      final docs=  await firebaseFirestore.collection(userCollection).doc(email).get();
//     log("$docs");
//      Userprofile userprofile=Userprofile(
//       name: docs["name"]
//      );
//      userData.add(userprofile);
//      log("${userData[0].name}");
//      }
// }
// }
import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:superx/Controller/firebaseAuthentication_controller.dart';
import 'package:superx/View/UserProfile.dart';

class FetchuserProfile {
  
  final String userEmail = AuthController.userEmail ?? 
      FirebaseAuth.instance.currentUser?.email ?? "";
    
  List<Userprofile> userData = [];

  List<String> collections = ["Doctors", "Trainers", "Accommodators", "Parents"];
  FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;

 
  Future<String> getUserCollection() async {
      log("userEmail to get data"+userEmail);
    for (int i = 0; i < collections.length; i++) {
      log("Checking in: ${collections[i]}");
      log(userEmail);

      final doc = await firebaseFirestore
          .collection(collections[i])
          .where('email',isEqualTo:userEmail )
          .get();

      if (doc.docs.isNotEmpty) {
        log("✅ User found in: ${collections[i]}");
        return collections[i];
        log("${doc}");
      }
    }

    return ""; 
  }


  Future<void> userInfo() async {
    String userCollection = await getUserCollection();
    log(userCollection);
    log("user email is"+"$userEmail");

    if (userCollection.isEmpty) {
      log("❌ No matching user collection found for: $userEmail");
      return;
    }

    final udocs = await firebaseFirestore
        .collection(userCollection)
        .where("email",isEqualTo: userEmail)
        .get();

  
var doc = udocs.docs.first;
 log("USER DATA :- ${doc["name"]}");
 log("USER DATA :- ${doc["address"]}");
 log("USER DATA :- ${doc["profileImageUrl"]}");


    Userprofile userprofile = Userprofile(
      email: doc['email'],
      uid: doc.id,
      name: doc["name"],
      address: doc["address"],
      profileImage: doc["profileImageUrl"],
      userType: doc["userType"]  
    );
  userData.clear();
   userData.add(userprofile);
    
  }
}