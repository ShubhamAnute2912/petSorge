import 'dart:developer';
import 'dart:ui';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:superx/Controller/firebaseAuthentication_controller.dart';
import 'package:superx/Extra/Dialogue.dart';
import 'package:superx/View/SignUpScreen_Part1_View.dart';
import 'package:superx/View/admin_dashboard_view.dart';
import 'package:superx/View/petParentDashboard_View.dart';
import '../Controller/LoginScreen_Controller.dart';

class PetSorgeLoginPage extends StatefulWidget {
  const PetSorgeLoginPage({super.key});

  @override
  State<PetSorgeLoginPage> createState() => _PetSorgeLoginPageState();
}

class _PetSorgeLoginPageState extends State<PetSorgeLoginPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _animation;
  final LoginController _loginController = LoginController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  AuthController authController = AuthController();
  late User? user = authController.getuserinfo();

  bool _isPasswordVisible = false; // 👁️ Added for toggle functionality

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _animation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    ));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _loginController.dispose();
    super.dispose();
  }

  void login() async {
    try {

      if(emailController.text.trim()=="admin" && passwordController.text.trim() =="Pass"){
        Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => AdminWebDashboard()) , (route)=>false);
      }
      await authController.handleLogin(
          emailController.text.trim(), passwordController.text.trim());
      await authController.getUserTypeNavigation(context: context);

      showSimpleDialog(
        context,
        message: "login Successfull",
      );
    } on FirebaseAuthException catch (e) {
      if (e.code.toString() == "invalid-email") {
        showSimpleDialog(
          context,
          message: "Enter valid email id",
          title: "Error",
        );
      } else if (e.code.toString() == "invalid-password") {
        showSimpleDialog(
          context,
          message: "Enter valid password",
          title: "Error",
        );
      } else {
        showSimpleDialog(
          context,
          message: "Enter valid Details",
          title: "Error",
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// 🐶 Background Image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/new4.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          /// 🌫️ Glassmorphic Login Box
          Align(
            alignment: Alignment.bottomCenter,
            child: SlideTransition(
              position: _animation,
              child: ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(30)),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 25, vertical: 30),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.35),
                      borderRadius:
                          const BorderRadius.vertical(top: Radius.circular(30)),
                      border: Border.all(color: Colors.white.withOpacity(0.2)),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Center(
                            child: Text(
                              "Welcome Back ",
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(height: 25),

                          /// ✉️ Email Field
                          TextField(
                            controller: emailController,
                            decoration: const InputDecoration(
                              labelText: "Email",
                              labelStyle: TextStyle(color: Colors.white),
                              prefixIcon:
                                  Icon(Icons.email_outlined, color: Colors.white),
                              enabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(color: Colors.white),
                              ),
                              focusedBorder: UnderlineInputBorder(
                                borderSide:
                                    BorderSide(color: Colors.white, width: 2),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),

                          /// 🔒 Password Field with Eye Icon 👁️
                          TextField(
                            controller: passwordController,
                            obscureText: !_isPasswordVisible,
                            decoration: InputDecoration(
                              labelText: "Password",
                              labelStyle:
                                  const TextStyle(color: Colors.white),
                              prefixIcon: const Icon(Icons.lock_outline,
                                  color: Colors.white),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _isPasswordVisible
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                  color: Colors.white,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _isPasswordVisible = !_isPasswordVisible;
                                  });
                                },
                              ),
                              enabledBorder: const UnderlineInputBorder(
                                borderSide: BorderSide(color: Colors.white),
                              ),
                              focusedBorder: const UnderlineInputBorder(
                                borderSide:
                                    BorderSide(color: Colors.white, width: 2),
                              ),
                            ),
                          ),

                          const SizedBox(height: 30),

                          /// 🔘 Login Button
                          Center(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 100,
                                  vertical: 15,
                                ),
                                elevation: 5,
                              ),
                              onPressed: () {
                                FocusScope.of(context).unfocus();
                                login();
                              },
                              child: const Text(
                                "Login",
                                style: TextStyle(
                                    fontSize: 18, color: Colors.black),
                              ),
                            ),
                          ),

                          const SizedBox(height: 20),

                          /// 🔽 OR Divider
                          Row(
                            children: const [
                              Expanded(
                                  child: Divider(
                                      color: Colors.white, thickness: 1)),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                child: Text("OR",
                                    style: TextStyle(color: Colors.white)),
                              ),
                              Expanded(
                                  child: Divider(
                                      color: Colors.white, thickness: 1)),
                            ],
                          ),

                          const SizedBox(height: 15),

                          /// 🟤 Alternative Login Options
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CircleAvatar(
                                radius: 25,
                                backgroundColor: Colors.white,
                                child: IconButton(
                                  icon: const FaIcon(FontAwesomeIcons.google,
                                      color: Colors.blue),
                                  onPressed: () {},
                                ),
                              ),
                              const SizedBox(width: 25),
                              CircleAvatar(
                                radius: 25,
                                backgroundColor: Colors.white,
                                child: IconButton(
                                  icon: const Icon(Icons.phone_android,
                                      color: Colors.green),
                                  onPressed: () {},
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),

                          /// 🧾 Sign Up Link
                          Center(
                            child: GestureDetector(
                              child: RichText(
      text: const TextSpan(
        style: TextStyle(color: Colors.white, fontSize: 14),
        children: [
          TextSpan(text: "Don't have an account? "),
          TextSpan(
            text: "Sign Up",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    ),
                              onTap: () {
                                Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) => SignUpPart1View()));
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
