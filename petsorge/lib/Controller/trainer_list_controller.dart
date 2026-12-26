import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:superx/Model/fetchTrainerList.dart';

class TrainerListController extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  List<fetchTrainerList> trainers = [];
  bool isLoading = true;
  int selectedIndex = 0;

  TrainerListController() {
    fetchTrainers();
  }

  Future<void> fetchTrainers() async {
    try {
      final snapshot = await _firestore.collection('Trainers').get();

      trainers = snapshot.docs.map((doc){
        final data = doc.data();

        return fetchTrainerList(
          //trainerid: 
          name: data['name'] ?? '',
          city: data['city'],
          userType:data["userType"]??"",
          uId: doc.id,
          price: data["price"]??'300',
          //userType: data['userType'],
          specialty: data['expertiseArea'] ?? '',
          profileImageUrl: data['profileImageUrl'] ?? '',
          experienceYears: data['experience'] ?? 0,
          rating: (data['rating'] ?? 4.5).toDouble(),
          distance: 2.0,
        );
      }).toList();

      log("✅ Trainers fetched: ${trainers.length}");
    } catch (e) {
      debugPrint("❌ Error fetching trainers: $e");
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
    // Optional: implement search
  }
}
