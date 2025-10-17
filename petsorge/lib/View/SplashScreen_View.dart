
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:superx/View/Getstarted_View.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  void navigationToscreen (BuildContext context){
    Future.delayed(Duration(seconds: 3),(){
      Navigator.of(context).pushReplacement(MaterialPageRoute(
        builder: (context){
          return OnboardingScreen();
        }
        ));

    });
  }


  @override
  Widget build(BuildContext context) {
    navigationToscreen(context);
    return Scaffold(
      backgroundColor: Color(0xFFFFF8F0),
     
      body:Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            
            Text("PET SORGE",style: GoogleFonts.oswald(fontSize: 60,fontWeight: FontWeight.bold),)
          ],
        ),
      )
    );
  }
}