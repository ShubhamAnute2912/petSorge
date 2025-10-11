import 'package:flutter/material.dart';
import 'package:superx/View/AccommodatorHomeScreen.dart';
import 'package:superx/View/AcoomodatorListView.dart';
import 'package:superx/View/DoctorHomeScreen.dart';
import 'package:superx/View/PetParentProfilePage.dart';
import 'package:superx/View/SplashScreen.dart';
import 'package:superx/View/TrainerHomeScreen.dart';
import 'package:superx/View/petParentDashboard.dart';
import 'package:superx/View/trainerview.dart';


void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}