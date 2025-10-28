import 'package:flutter/material.dart';
import 'package:superx/Controller/fetchAppointment_controller.dart';
import '../Model/DoctorHomeScreen_Model.dart';

class DoctorHomeController extends ChangeNotifier {
  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);

  int selectedIndex = 0;
  FetchAppointmentController fetchAppointmentController = FetchAppointmentController();
 

  // Later this can come from Firebase or API
  List<Appointment> appointments = [
    Appointment(petName: "Bella", reason: "Fever Checkup", time: "10:00 AM"),
    Appointment(petName: "Charlie", reason: "Vaccination", time: "12:30 PM"),
  ];

  void onBottomNavTap(int index) {
    selectedIndex = index;
    notifyListeners();
  }
}
