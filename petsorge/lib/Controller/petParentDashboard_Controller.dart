import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ParentData{
  Future<String?> getParentName() async {
  String email = FirebaseAuth.instance.currentUser!.email!;

  final snap = await FirebaseFirestore.instance
      .collection("Parents")
      .where("email", isEqualTo: email)
      .limit(1)
      .get();

  if (snap.docs.isNotEmpty) {
    return snap.docs.first["name"]; // ✅ Fetch name field
  } else {
    return null;
  }
}

}