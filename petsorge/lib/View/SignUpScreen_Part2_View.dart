// import 'dart:developer';

// import 'package:flutter/material.dart';
// import 'package:superx/View/SignUpScreen_Part1_View.dart';
// import '../Controller/SignUpScreen_Controller.dart';

// class SignUpPart2View extends StatefulWidget {
//   final String userType;
//   final Map<String, String> userData;

//   const SignUpPart2View({
//     super.key,
//     required this.userType,
//     required this.userData,
//   });

//   @override
//   State<SignUpPart2View> createState() => _SignUpPart2ViewState();
// }

// class _SignUpPart2ViewState extends State<SignUpPart2View> {
//   final SignUpController _controller = SignUpController();

//   static const Color primaryColor = Color(0xFFF7B267);
//   static const Color secondaryColor = Color(0xFFDAB49D);
//   static const Color backgroundColor = Color(0xFFFFF8F0);
//   static const Color textColor = Color(0xFF3A3A3A);
//   SignUpPart1ViewState signUpPart1Viewobj = SignUpPart1ViewState();
//   late String email=signUpPart1Viewobj.getEmail();
//   late String password=signUpPart1Viewobj.getPassword();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: backgroundColor,
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         title: Text(
//           "${widget.userType} Details",
//           style: const TextStyle(color: textColor, fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//         actions: [
//           TextButton(
//             onPressed: () {  log("shubham");Navigator.popUntil(context, (route) => route.isFirst); signUpPart1Viewobj.signup(email: email,password: password); 
//                 log(password);},
//             child: const Text("Skip",
//                 style: TextStyle(color: primaryColor, fontSize: 16)),
//           ),
//         ],
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(22),
//         child: Column(
//           children: [
//             GestureDetector(
//               onTap: () async {
//                 await _controller.pickProfileImage();
//                 log(email);
//                 log(password);
//                 setState(() {}); // refresh UI
//               },
//               child: Column(
//                 children: [
//                   CircleAvatar(
//                     radius: 45,
//                     backgroundColor: secondaryColor.withOpacity(0.5),
//                     backgroundImage: _controller.profileImage != null
//                         ? FileImage(_controller.profileImage!)
//                         : null,
//                     child: _controller.profileImage == null
//                         ? const Icon(Icons.camera_alt, color: Colors.white, size: 35)
//                         : null,
//                   ),
//                   const SizedBox(height: 8),
//                   const Text("Upload Profile Photo",
//                       style: TextStyle(color: textColor, fontWeight: FontWeight.w500)),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 25),
//             // Updated user-type specific fields with picker support
//             ..._controller.getUserTypeSpecificFields(context, widget.userType)
//                 .map((widgetField) {
//               // If the widget is an upload button, override onPressed to pick file
//               return widgetField;
//             }),
//             const SizedBox(height: 30),
//             ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: primaryColor,
//                 shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(15)),
//                 padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 15),
//               ),
//               onPressed: () {
//                   signUpPart1Viewobj.signup(email: email,password: password);
//                 //singup code to be written
//               },
//               child: const Text("Sign Up",
//                   style: TextStyle(fontSize: 18, color: Colors.white)),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
