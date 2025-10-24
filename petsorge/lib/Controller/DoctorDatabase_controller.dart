import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:superx/Model/DoctorDatabase_model.dart';

class DoctordatabaseController {

 FirebaseFirestore firebaseFirestore=FirebaseFirestore.instance;

  Future<void>addDoctor(Doctor dc)async{
    await firebaseFirestore.collection("Doctors").add(dc.toMap());
  }
}