import 'package:flutter/material.dart';
import '../Model/accommodator.dart';

class AccommodatorListController extends ChangeNotifier {
  // Colors
  final Color primaryColor = const Color(0xFFF7B267);
  final Color secondaryColor = const Color(0xFFDAB49D);
  final Color backgroundColor = const Color(0xFFFFF8F0);
  final Color textColor = const Color(0xFF3A3A3A);

  int selectedIndex = 0;

  List<Accommodator> accommodators = [
    Accommodator(
      id: "A1",
      name: "Happy Tails Boarding",
      type: "Pet Boarding & Daycare",
      imageUrl: "https://picsum.photos/400/200",
      description:
          "A safe and friendly place for your pets with play areas, AC rooms and 24/7 care.",
      experienceYears: 5,
      pricePerNight: 1200,
      distance: 3.2,
      rating: 4.7,
      availableDays: ["Mon, 20", "Tue, 21", "Wed, 22"],
      availableTimes: ["Morning", "Afternoon", "Evening"],
    ),
    Accommodator(
      id: "A2",
      name: "Paw Paradise",
      type: "Pet Boarding",
      imageUrl: "https://picsum.photos/401/200",
      description: "Comfortable stay for your pets with daily walks and activities.",
      experienceYears: 3,
      pricePerNight: 900,
      distance: 2.5,
      rating: 4.5,
      availableDays: ["Thu, 23", "Fri, 24", "Sat, 25"],
      availableTimes: ["Morning", "Evening"],
    ),
  ];

  void onSearch(String query) {
    // Implement search logic
    print("Searching for $query");
  }

  void onBottomNavTap(int index) {
    selectedIndex = index;
    notifyListeners();
  }
}
