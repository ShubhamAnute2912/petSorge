import 'package:flutter/material.dart';
import 'package:superx/Model/fetchAccommodatorList.dart';
import '../Model/accommodator.dart';
import '../View/booking_form_screen.dart';

class AccommodatorController {
  void navigateToBookingForm(
      BuildContext context, fetchAccommodatorList accommodator, String day, String time) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BookingFormScreen(
          accommodator: accommodator,
          selectedDay: day,
          selectedTime: time,
        ),
      ),
    );
  }

  void seeLocation(BuildContext context, Accommodator accommodator) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Opening location of ${accommodator.name}...")),
    );
  }
}
