import 'package:firebase_auth/firebase_auth.dart';

class AuthModel {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  
  Future<UserCredential> signUp(String email, String password)  async{
    UserCredential userCredential= await   _auth.createUserWithEmailAndPassword(email: email, password: password);
    return userCredential;
  }

  
  Future<void> login(String email, String password) async {
    await _auth.signInWithEmailAndPassword(email: email, password: password);
  }


  Future<void> logout() async {
    await _auth.signOut();
  }
}
