import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:superx/Model/PetParentDatabase_Model.dart';
import 'package:superx/Model/petDatabase_model.dart';

class PetparentdatabaseController{
Future<String>addParent(Parent parent)async{
 FirebaseFirestore firebaseFirestore=FirebaseFirestore.instance;

 final doc=await firebaseFirestore.collection("Parents").add(parent.toMap());

   String id=doc.id;
return id;

}
Future<String>addPet(String parentId,Pet pet)async{
 FirebaseFirestore firebaseFirestore=FirebaseFirestore.instance;

 final doc=await firebaseFirestore.collection("Parents").doc(parentId).collection("Pets").add(pet.toMap());

   String id=doc.id;
return id;

}


}