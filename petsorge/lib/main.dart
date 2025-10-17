import 'package:flutter/material.dart';
import 'package:superx/View/AccommodatorHomeScreen_View.dart';
import 'package:superx/View/AcoomodatorListView_View.dart';
import 'package:superx/View/DoctorHomeScreen_View.dart';
import 'package:superx/View/PetParentProfilePage_View.dart';
import 'package:superx/View/SplashScreen_View.dart';
import 'package:superx/View/TrainerHomeScreen_View.dart';
import 'package:superx/View/petParentDashboard_View.dart';
import 'package:superx/View/trainerview_View.dart';


void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:SplashScreen(),
    );
  }
}