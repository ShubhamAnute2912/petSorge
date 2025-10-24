import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:superx/Model/TrainerDatabase_model.dart';

class TrainerdatabaseController {
 FirebaseFirestore firebaseFirestore=FirebaseFirestore.instance;
 
  Future<void>addTrainers(Trainer trainer)async{
    await firebaseFirestore.collection("Trainers").add(trainer.toMap());
  }
}