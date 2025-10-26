


import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:superx/Model/doctorFetchList.dart';
import 'package:superx/Model/doctorview_Model.dart';

class DoctorController extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);

  int selectedIndex = 0;
  bool isLoading = true;

  /// List that will store all doctors fetched from Firestore
  List<Doctorfetchlist> doctors = [];

  DoctorController() {
    fetchDoctors();
  }

  /// ✅ Fetch all doctors from Firestore
  Future<void> fetchDoctors() async {
    try {
      final doctorSnapshot = await _firestore.collection('Doctors').get();

      doctors = doctorSnapshot.docs.map((doc) {
        final data = doc.data();


          return Doctorfetchlist(
            name: data['name'], 
            imageUrl: data['profileImageUrl'], 
            experienceYears: data['experienceYears'], 
            specialization: data['specialization'], 
            clinicName: data['clinicName']
            );
          }).toList();

      //   return Doctor(
      //     name: data['name'] ?? 'Unknown Doctor',
      //     specialty: data['specialty'] ?? 'General Veterinary',
      //     rating: double.tryParse(data['rating']?.toString() ?? '') ?? 4.5,
      //     distance: data['distance']?.toString() ?? '2 km',
      //     image: data['profileImageUrl'] ??
      //         'https://via.placeholder.com/150', // fallback image
      //   );
      // }).toList();

      isLoading = false;
      notifyListeners();
    } catch (e) {
      debugPrint("Error fetching doctors: $e");
      isLoading = false;
      notifyListeners();
    }
  }

  void onBottomNavTap(int index) {
    selectedIndex = index;
    notifyListeners();
  }

  void onSearch(String query) {
    debugPrint("Search submitted: $query");
  }

  void onDoctorTap(String name) {
    debugPrint("Doctor card tapped: $name");
  }
}












// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:superx/Model/doctorview_Model.dart';

// class DoctorController extends ChangeNotifier {

//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;

//   static const Color primaryColor = Color(0xFFF7B267);
//   static const Color secondaryColor = Color(0xFFDAB49D);
//   static const Color backgroundColor = Color(0xFFFFF8F0);
//   static const Color textColor = Color(0xFF3A3A3A);

//   int selectedIndex = 0;
//   Iterable<dynamic>? allDoctors=[];

//   void fetchDoctors()async{
//     final doctorSnapShot = await _firestore.collection('Doctors').get();
//     allDoctors = doctorSnapShot.docs.map();
//   }
  
  

//   List<Doctor> doctors = [
//     Doctor(
//       name: "Dr. Anna Johanson",
//       specialty: "Veterinary Behavioral",
//       rating: 4.8,
//       distance: "1 km",
//       image: "https://via.placeholder.com/150",
//     ),
//     Doctor(
//       name: "Dr. Vernon Chwe",
//       specialty: "Veterinary Surgery",
//       rating: 4.9,
//       distance: "1.5 km",
//       image: "https://via.placeholder.com/150",
//     ),
//   ];

//   void onBottomNavTap(int index) {
//     selectedIndex = index;
//     notifyListeners();
//   }

//   void onSearch(String query) {
//     print("Search submitted: $query");
//   }

//   void onDoctorTap(String name) {
//     print("Doctor card tapped: $name");
//   }

//   // ✅ Firebase or API method placeholder
//   Future<void> fetchDoctorsFromFirebase() async {
//     // TODO: Add Firebase fetching logic later
//     // Example:
//     // final snapshot = await FirebaseFirestore.instance.collection('doctors').get();
//     // doctors = snapshot.docs.map((doc) => Doctor.fromMap(doc.data())).toList();
//     notifyListeners();
//   }
// }
