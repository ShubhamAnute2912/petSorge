
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:superx/Model/fetchAccommodatorList.dart';

class AccommodatorListController extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  List<fetchAccommodatorList> accommodators = [];
  bool isLoading = true;
  int selectedIndex = 0;

  final Color backgroundColor = const Color(0xFFF5F5F5);
  final Color primaryColor = Colors.teal;
  final Color secondaryColor = Colors.black54;
  final Color textColor = Colors.black87;

  AccommodatorListController() {
    fetchAccommodators();
  }

  final List<String> daysOfWeek = ["Monday",  "Tuesday",  "Wednesday",
      "Thursday",  "Friday",  "Saturday",  "Sunday"];

  Future<void> fetchAccommodators() async {
    try {
      final snapshot = await _firestore.collection('Accommodators').get();
      

      accommodators = snapshot.docs.map((doc){        
        final data = doc.data();
        return fetchAccommodatorList(
          city: data['city']?.toString() ?? '',
          isVerified: data['isVerified'],
          uId: doc.id,          
          availableDays:daysOfWeek,
          availableTimes: List<String>.from(data['availableTimeSlots']),
          name: data['name'],
          experienceYears: data['experience'],
          type: data['availableServices'],
          imageUrl: data['profileImageUrl'],
          rating: 4.5,
          distance: 2.0,

        );
      }).toList();

      debugPrint(accommodators as String?);
      log("fetch done");
    } catch (e) {
      debugPrint("Error fetching accommodators: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void onBottomNavTap(int index) {
    selectedIndex = index;
    notifyListeners();
  }

  void onSearch(String query) {
    // Implement search if needed
  }
}
