import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:superx/View/SplashScreen_View.dart';
import 'package:superx/View/admin_dashboard_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
 //use ur firebase api key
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