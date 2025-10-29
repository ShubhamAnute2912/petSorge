import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:superx/View/SplashScreen_View.dart';
import 'package:superx/View/admin_dashboard_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    
    options:FirebaseOptions(
      apiKey:"AIzaSyAgt7XBZLHjRMIp-eAVkzl0TdHsAwwXlxg" ,
      appId:"1:706941855915:android:754a5288a3a39cc19cafee" ,
      messagingSenderId: "706941855915",
      projectId:"flutter-72ad6", 
      storageBucket: "flutter-72ad6.firebasestorage.app"   
    ),  
  );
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