import 'package:flutter/material.dart';
import 'package:superx/Model/AcoomodatorListView_Model.dart';

class AccommodatorController extends ChangeNotifier {
  int selectedIndex = 0;

  final List<AccommodatorListViewModel> accommodators = [
    AccommodatorListViewModel(
      name: "Happy Paws Hotel",
      type: "Pet Boarding",
      rating: 4.7,
      distance: "2 km",
      image: "https://via.placeholder.com/150",
    ),
    AccommodatorListViewModel(
      name: "Furry Stay Inn",
      type: "Daycare & Boarding",
      rating: 4.9,
      distance: "2.5 km",
      image: "https://via.placeholder.com/150",
    ),
    AccommodatorListViewModel(
      name: "Cozy Kennels",
      type: "Overnight Pet Stay",
      rating: 4.6,
      distance: "3.1 km",
      image: "https://via.placeholder.com/150",
    ),
  ];

  void updateSelectedIndex(int index) {
    selectedIndex = index;
    notifyListeners();
  }

  void onSearch(String query) {
    // In future: filter list or fetch from Firebase
    print("Search submitted: $query");
  }

  List<AccommodatorListViewModel> getAll() => accommodators;
}
