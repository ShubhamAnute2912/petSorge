import 'package:firebase_auth/firebase_auth.dart';
import 'package:superx/Model/FirebaseAuthentication_Model.dart';



class AuthController {
  final AuthModel _authModel = AuthModel();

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
    await _authModel.login(email, password);
  }

  Future<void> handleLogout() async {
    await _authModel.logout();
  }

  User? getuserinfo(){
  return FirebaseAuth.instance.currentUser;
  }
}
