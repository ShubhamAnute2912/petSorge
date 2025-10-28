import 'dart:developer';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart'; // ✅ added for animations
import 'package:superx/Controller/firebaseAuthentication_controller.dart';
import 'package:superx/View/AccommodatorSignUp_View.dart';
import 'package:superx/View/DoctorSignUp_View.dart';
import 'package:superx/View/PetParentSignUp_View.dart';
import 'package:superx/View/TrainerSignUp_View.dart';
import '../Controller/SignUpScreen_Controller.dart';

class SignUpPart1View extends StatefulWidget {
  const SignUpPart1View({super.key});

  @override
  State<SignUpPart1View> createState() => SignUpPart1ViewState();
}

class SignUpPart1ViewState extends State<SignUpPart1View> {
  final SignUpController _controller = SignUpController();

  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);

  static TextEditingController nameController = TextEditingController();
  static TextEditingController userNameController = TextEditingController();
  static TextEditingController emailController = TextEditingController();
  static TextEditingController passwordController = TextEditingController();
  static TextEditingController confirmPasswordController = TextEditingController();
  static TextEditingController addressController = TextEditingController();
  static TextEditingController cityController = TextEditingController();
  static TextEditingController stateController = TextEditingController();
  static TextEditingController userTypeController = TextEditingController();
  static final AuthController authController = AuthController();

  bool _obscurePassword = true; // ✅ for hide/unhide
  bool _obscureConfirmPassword = true; // ✅ for hide/unhide

  static Future<void> signup({required String email, required String password}) async {
    UserCredential userCredentialobj =
        await authController.handleSignUp(emailController.text.trim(), passwordController.text.trim());
    log("$userCredentialobj");
  }

  static String? sharedEmail;
  static String? sharedPassword;
  static String? sharedName;
  static String? sharedAddress;
  static String? shardeCity;
  static String? sharedState;
  static String? sharedUserType;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: const Text(
          "Create Your Account",
          style: TextStyle(color: textColor, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _animatedField(
              TextFormField(
                controller: nameController,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: "Enter Name",
                  filled: true,
                  fillColor: const Color(0xFFFFF1E0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              0,
            ),
            const SizedBox(height: 10),

            _animatedField(
              TextFormField(
                controller: emailController,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: "Enter emailId",
                  filled: true,
                  fillColor: const Color(0xFFFFF1E0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              1,
            ),
            const SizedBox(height: 10),

            // ✅ Password field with toggle visibility
            _animatedField(
              TextFormField(
                controller: passwordController,
                obscureText: _obscurePassword,
                decoration: InputDecoration(
                  labelText: "Enter Password",
                  filled: true,
                  fillColor: const Color(0xFFFFF1E0),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword ? Icons.visibility_off : Icons.visibility,
                      color: Colors.grey.shade700,
                    ),
                    onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              2,
            ),
            const SizedBox(height: 10),

            // ✅ Confirm password field with toggle visibility
            _animatedField(
              TextFormField(
                controller: confirmPasswordController,
                obscureText: _obscureConfirmPassword,
                decoration: InputDecoration(
                  labelText: "Confirm Password",
                  filled: true,
                  fillColor: const Color(0xFFFFF1E0),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureConfirmPassword ? Icons.visibility_off : Icons.visibility,
                      color: Colors.grey.shade700,
                    ),
                    onPressed: () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              3,
            ),
            const SizedBox(height: 10),

            _animatedField(
              TextFormField(
                controller: addressController,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: "Enter Address",
                  filled: true,
                  fillColor: const Color(0xFFFFF1E0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              4,
            ),
            const SizedBox(height: 8),

            _animatedField(
              DropdownButtonHideUnderline(
                child: DropdownButtonFormField<String>(
                  isExpanded: true,
                  decoration: InputDecoration(
                    filled: true,
                    labelText: "Select State",
                    fillColor: const Color(0xFFFFF1E0),
                    border:
                        OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                  ),
                  value: _controller.selectedState,
                  items: _controller.statesIndia
                      .map((type) => DropdownMenuItem(value: type, child: Text(type)))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      _controller.selectedState = value!;
                      stateController.text = value;
                    });
                  },
                  icon: const Icon(Icons.arrow_drop_down_rounded, color: secondaryColor),
                ),
              ),
              5,
            ),
            const SizedBox(height: 25),

            _animatedField(
              TextFormField(
                controller: cityController,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: "Enter City",
                  filled: true,
                  fillColor: const Color(0xFFFFF1E0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              6,
            ),
            const SizedBox(height: 10),

            _animatedField(
              DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  filled: true,
                  labelText: "Select UserType",
                  fillColor: const Color(0xFFFFF1E0),
                  border:
                      OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                ),
                value: _controller.selectedUserType,
                items: _controller.userTypes
                    .map((type) => DropdownMenuItem(value: type, child: Text(type)))
                    .toList(),
                onChanged: (value) => setState(() => _controller.selectedUserType = value),
                icon: const Icon(Icons.arrow_drop_down_rounded, color: secondaryColor),
              ),
              7,
            ),
            const SizedBox(height: 25),

            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 15),
                ),
                onPressed: () {
                  FocusScope.of(context).unfocus(); // ✅ hide keyboard on button press
                  if (confirmPasswordController.text.trim() != passwordController.text.trim()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      showSnackBar(snackBarmsg: "Confirm your password once again!!"),
                    );
                    return;
                  } else {
                    sharedEmail = emailController.text.trim();
                    sharedPassword = passwordController.text.trim();
                    sharedName = nameController.text.trim();
                    sharedAddress = addressController.text.trim();
                    shardeCity = cityController.text.trim();
                    sharedUserType = userTypeController.text.trim();
                    sharedState = stateController.text.trim();

                    sharedName = nameController.text.trim();

                    if (_controller.selectedUserType == "Pet Doctor") {
                      Navigator.of(context).push(MaterialPageRoute(builder: (context) => DoctorsignupView()));
                    } else if (_controller.selectedUserType == "Accommodator") {
                      Navigator.of(context).push(MaterialPageRoute(builder: (context) => AccommodatorsignupView()));
                    } else if (_controller.selectedUserType == "Trainer") {
                      Navigator.of(context).push(MaterialPageRoute(builder: (context) => TrainersignupView()));
                    } else {
                      Navigator.of(context).push(MaterialPageRoute(builder: (context) => PetParentsignupView()));
                    }
                  }
                },
                child: const Text(
                  "Next",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ).animate().fadeIn(duration: 600.ms, delay: 400.ms),
          ],
        ),
      ),
    );
  }

  // ✅ Wrapper method to animate each field
  Widget _animatedField(Widget child, int index) {
    return child
        .animate()
        .fadeIn(duration: 600.ms, delay: (index * 100).ms)
        .slideY(begin: 0.2, end: 0, duration: 600.ms);
  }

  SnackBar showSnackBar({String? snackBarmsg}) {
    return SnackBar(content: Text(snackBarmsg!));
  }

  void dispose() {
    super.dispose();
    emailController.clear();
    cityController.clear();
    confirmPasswordController.clear();
    nameController.clear();
    passwordController.clear();
    addressController.clear();
    userTypeController.clear();
    stateController.clear();
  }
}
