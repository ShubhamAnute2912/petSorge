import 'package:flutter/material.dart';
import '../Model/servicesScreen_Model.dart';

class ServicesController extends ChangeNotifier {
  int selectedIndex = 0;

  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);

  final List<DoctorModel> doctors = [
    DoctorModel(
      name: "Dr. Anna Johanson",
      specialty: "Veterinary Behavioral",
      rating: 4.8,
      distance: "1 km",
      image: "https://via.placeholder.com/150",
    ),
    DoctorModel(
      name: "Dr. Vernon Chwe",
      specialty: "Veterinary Surgery",
      rating: 4.9,
      distance: "1.5 km",
      image: "https://via.placeholder.com/150",
    ),
  ];

  /// 🔹 Handles bottom navigation
  void onBottomNavTap(int index) {
    selectedIndex = index;
    notifyListeners();
    debugPrint("Bottom Nav Button Tapped: $index");
  }

  /// 🔹 Handles search
  void onSearch(String query) {
    debugPrint("Search submitted: $query");
  }

  /// 🔹 When a doctor card is tapped
  void onDoctorTap(String doctorName) {
    debugPrint("Doctor card tapped: $doctorName");
  }

  /// 🔹 Navigate to service details
  void onServiceTap(BuildContext context, String serviceName) {
    Navigator.pushNamed(
      context,
      '/serviceDetail',
      arguments: serviceName,
    );
  }
}
