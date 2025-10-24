import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:superx/Model/AccommodatorDatabase_model.dart';

class AccommodatordatabaseController {
 FirebaseFirestore firebaseFirestore=FirebaseFirestore.instance;

  Future<void>addAccommodator(Accommodator acc)async{
    await firebaseFirestore.collection("Accommodators").add(acc.toMap());
  }
}