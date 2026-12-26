import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:superx/Model/PetParentProfilePage_Model.dart';
import '../Model/petProfilePage_model.dart';

class PetParentProfileController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<ParentModel?> fetchParentProfile() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return null;

    final querySnapshot = await _firestore
        .collection('Parents')
        .where('email', isEqualTo: user.email)
        .get();

    if (querySnapshot.docs.isEmpty) return null;

    final doc = querySnapshot.docs.first;
    return ParentModel.fromMap(doc.id, doc.data());
  }

  Future<List<PetModel>> fetchPets(String parentId) async {
    final snapshot = await _firestore
        .collection('Parents')
        .doc(parentId)
        .collection('Pets')
        .get();

    return snapshot.docs
        .map((doc) => PetModel.fromMap(doc.id, doc.data()))
        .toList();
  }

  Future<void> addPet(String parentId, PetModel pet) async {
    await _firestore
        .collection('Parents')
        .doc(parentId)
        .collection('Pets')
        .add(pet.toMap());
  }

  Future<void> updatePet(String parentId, PetModel pet) async {
    await _firestore
        .collection('Parents')
        .doc(parentId)
        .collection('Pets')
        .doc(pet.id)
        .update(pet.toMap());
  }

  Future<void> deletePet(String parentId, String petId) async {
    await _firestore
        .collection('Parents')
        .doc(parentId)
        .collection('Pets')
        .doc(petId)
        .delete();
  }
}
