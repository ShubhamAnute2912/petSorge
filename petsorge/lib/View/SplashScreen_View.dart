
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:superx/Controller/user_controller.dart';
import 'package:superx/View/Getstarted_View.dart';
import 'package:superx/View/petParentDashboard_View.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

 void navigateToScreen(BuildContext context) {
    Future.delayed(Duration(seconds: 7), () async {
      UserController userControllerObj = UserController();
        await userControllerObj.getSharedPrefData();
          log("IS USER LOOGED IN: ${userControllerObj.isUserLoggedIn}");
              if (userControllerObj.isUserLoggedIn){
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(
                builder: (context) {
              //return PetParentHomeScreen();
              return OnboardingScreen();
          },
      ),
    );
    } else {
//LOGIN SCREEN
    Navigator.of(context).pushReplacement(
    MaterialPageRoute(
    builder: (context) {
      return OnboardingScreen();
      },
    ),
  );  
      }
    });
    }


  @override
  Widget build(BuildContext context) {
    navigateToScreen(context);
    return Scaffold(
      backgroundColor: Color(0xFFFFF8F0),
     
      body:Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/logo.png"),
            
            // Text("PET SORGE",style: GoogleFonts.oswald(fontSize: 60,fontWeight: FontWeight.bold),)
          ],
        ),
      )
    );
  }
}