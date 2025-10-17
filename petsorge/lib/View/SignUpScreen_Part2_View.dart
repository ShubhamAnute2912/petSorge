import 'package:flutter/material.dart';
import '../Controller/SignUpScreen_Controller.dart';

class SignUpPart2View extends StatefulWidget {
  final String userType;
  final Map<String, String> userData;

  const SignUpPart2View({super.key, required this.userType, required this.userData});

  @override
  State<SignUpPart2View> createState() => _SignUpPart2ViewState();
}

class _SignUpPart2ViewState extends State<SignUpPart2View> {
  final SignUpController _controller = SignUpController();

  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Text(
          "${widget.userType} Details",
          style: const TextStyle(color: textColor, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          children: [
            ..._controller.getUserTypeSpecificFields(widget.userType),

            const SizedBox(height: 30),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 15),
              ),
              onPressed: () => _controller.submitSignup(context, widget.userData, widget.userType),
              child: const Text("Sign Up", style: TextStyle(fontSize: 18, color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}