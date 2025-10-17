import 'package:flutter/material.dart';
import '../Model/LoginScreen_Model.dart';
import '../View/petParentDashboard_View.dart';

class LoginController {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  Future<void> login(BuildContext context) async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter email and password")),
      );
      return;
    }

    // 🔹 Firebase Auth or API integration placeholder
    // await FirebaseAuth.instance.signInWithEmailAndPassword(email: email, password: password);

    // 🔹 Temporary: Navigate directly
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => PetParentHomeScreen()),
    );
  }

  void dispose() {
    emailController.dispose();
    passwordController.dispose();
  }
}
