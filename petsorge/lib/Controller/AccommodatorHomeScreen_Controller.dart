import 'package:flutter/material.dart';
import 'package:superx/Model/AccommodatorHomeScreen_Model.dart';

class AccommodatorHomeController extends ChangeNotifier {
  int selectedIndex = 0;

  // Mock Data (Later you can replace this with Firebase/API data)
  List<BookingModel> bookings = [
    BookingModel(
        petName: "Max", checkIn: "Check-in: 10 Oct", checkOut: "Check-out: 12 Oct", status: "Ongoing"),
    BookingModel(
        petName: "Coco", checkIn: "Check-in: 14 Oct", checkOut: "Check-out: 17 Oct", status: "Upcoming"),
  ];

  List<ReviewModel> reviews = [
    ReviewModel(reviewerName: "John D.", comment: "Great host! My dog was very comfortable.", rating: 5),
    ReviewModel(reviewerName: "Priya S.", comment: "Clean place and regular updates. Recommended!", rating: 4),
  ];

  void onTabChange(int index) {
    selectedIndex = index;
    notifyListeners();
  }
}
