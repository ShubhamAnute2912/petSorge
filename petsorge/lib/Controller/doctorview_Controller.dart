import 'package:flutter/material.dart';
import 'package:superx/Model/doctorview_Model.dart';

class DoctorController extends ChangeNotifier {
  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);

  int selectedIndex = 0;

  List<Doctor> doctors = [
    Doctor(
      name: "Dr. Anna Johanson",
      specialty: "Veterinary Behavioral",
      rating: 4.8,
      distance: "1 km",
      image: "https://via.placeholder.com/150",
    ),
    Doctor(
      name: "Dr. Vernon Chwe",
      specialty: "Veterinary Surgery",
      rating: 4.9,
      distance: "1.5 km",
      image: "https://via.placeholder.com/150",
    ),
  ];

  void onBottomNavTap(int index) {
    selectedIndex = index;
    notifyListeners();
  }

  void onSearch(String query) {
    print("Search submitted: $query");
  }

  void onDoctorTap(String name) {
    print("Doctor card tapped: $name");
  }

  // ✅ Firebase or API method placeholder
  Future<void> fetchDoctorsFromFirebase() async {
    // TODO: Add Firebase fetching logic later
    // Example:
    // final snapshot = await FirebaseFirestore.instance.collection('doctors').get();
    // doctors = snapshot.docs.map((doc) => Doctor.fromMap(doc.data())).toList();
    notifyListeners();
  }
}
