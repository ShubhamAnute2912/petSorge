import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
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
 static TextEditingController stateController =TextEditingController();
 static TextEditingController userTypeController = TextEditingController();
  static final AuthController authController=AuthController();

  static Future<void> signup({required String email,required String password})async{
    UserCredential userCredentialobj=await authController.handleSignUp(emailController.text.trim(),passwordController.text.trim());



    log("${userCredentialobj}");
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
            Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: TextFormField(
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
            ),
            const SizedBox(height: 10),

            // Padding(
            //   padding: const EdgeInsets.only(bottom: 18),
            //   child: TextFormField(
            //     controller: userNameController,
            //     keyboardType: TextInputType.text,
            //     decoration: InputDecoration(
            //       labelText: "Enter Username",
            //       filled: true,
            //       fillColor: const Color(0xFFFFF1E0),
            //       border: OutlineInputBorder(
            //         borderRadius: BorderRadius.circular(15),
            //         borderSide: BorderSide.none,
            //       ),
            //     ),
            //   ),
            // ),
            // const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: TextFormField(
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
            ),
            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: TextFormField(
                controller: passwordController,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: "Enter Password",
                  filled: true,
                  fillColor: const Color(0xFFFFF1E0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: TextFormField(
                controller: confirmPasswordController,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: "Confirm Password",
                  filled: true,
                  fillColor: const Color(0xFFFFF1E0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: TextFormField(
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
            ),
            const SizedBox(height: 8),

            DropdownButtonHideUnderline(
              child: DropdownButtonFormField<String>(
                isExpanded: true,
                decoration: InputDecoration(
                  filled: true,
                  labelText: "Select State",
                  fillColor: const Color(0xFFFFF1E0),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                ),
                value: _controller.selectedState,
                items: _controller.statesIndia.map((type) => DropdownMenuItem(value: type, child: Text(type))).toList(),
                onChanged: (value) {
                  setState(() {
                    _controller.selectedState = value!;
                    stateController.text = value;
                  });
                },
                icon: const Icon(Icons.arrow_drop_down_rounded, color: secondaryColor),
              ),
            ),

            const SizedBox(height: 25),
            
            Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: TextFormField(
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
            ),
            const SizedBox(height: 10),            

            DropdownButtonFormField<String>(
              decoration: InputDecoration(
                filled: true,
                labelText: "Select UserType",
                fillColor: const Color(0xFFFFF1E0),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
              ),
              value: _controller.selectedUserType,
              items: _controller.userTypes.map((type) => DropdownMenuItem(value: type, child: Text(type))).toList(),
              onChanged: (value) => setState(() => _controller.selectedUserType = value),
              icon: const Icon(Icons.arrow_drop_down_rounded, color: secondaryColor),
            ),

            const SizedBox(height: 25),

            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 15),
                ),
                onPressed:(){
                  
                  if(confirmPasswordController.text.trim() != passwordController.text.trim()){
                      ScaffoldMessenger.of(context).showSnackBar(
                        showSnackBar(snackBarmsg: "Confirm your password once again!!"),
                      );
                      return;
                  }else{
                  sharedEmail = emailController.text.trim();
                  sharedPassword = passwordController.text.trim();
                  sharedName=nameController.text.trim();
                  sharedAddress=addressController.text.trim();
                  shardeCity=cityController.text.trim();
                  sharedUserType=userTypeController.text.trim();
                  sharedState=stateController.text.trim();

                  //dispose();
                   // signup(email: emailController.text.trim(),password: passwordController.text.trim());
                  sharedName=nameController.text.trim();
                    if(_controller.selectedUserType == "Pet Doctor"){                      
                      Navigator.of(context).push(MaterialPageRoute(builder: (context){return DoctorsignupView();}));
                    }else if(_controller.selectedUserType == "Accommodator"){
                      Navigator.of(context).push(MaterialPageRoute(builder: (context){return AccommodatorsignupView();}));
                    }else if(_controller.selectedUserType == "Trainer"){
                      Navigator.of(context).push(MaterialPageRoute(builder: (context){return TrainersignupView();}));
                    }else{
                      Navigator.of(context).push(MaterialPageRoute(builder: (context){return PetParentsignupView();}));
                    }                                    
                }
                },
                child: const Text(
                  "Next",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  SnackBar showSnackBar({String? snackBarmsg}){
    return SnackBar(content: Text(snackBarmsg!));
  }

  void dispose(){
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