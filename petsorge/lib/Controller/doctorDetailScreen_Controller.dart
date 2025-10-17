import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:superx/Model/doctorDetailScreen_Model.dart';

class DoctorController extends ChangeNotifier {
  final DoctorDetailScreenModel doctor = DoctorDetailScreenModel(
    name: "Dr. Anna Jhonason",
    specialization: "Veterinary Behavioral",
    imageUrl: "https://randomuser.me/api/portraits/women/44.jpg",
    experience: "11 years",
    price: "\$250",
    distance: "2.5 Km",
    about:
        "Dr. Maria Nailis is a highly experienced veterinarian with 11 years of dedicated practice, showcasing a professional and caring attitude toward pets.",
    availableDays: ['Fri, 6', 'Sat, 7', 'Sun, 8', 'Mon, 9', 'Tue, 10'],
    availableTimes: ['09:00', '12:00', '15:00', '18:00', '19:30'],
  );

  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);

  DateTime selectedDate = DateTime.now();
  String? selectedDay;
  String? selectedTime;

  String get formattedDate => DateFormat('MMMM, yyyy').format(selectedDate);

  void selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: primaryColor,
              onPrimary: Colors.white,
              onSurface: textColor,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(foregroundColor: primaryColor),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != selectedDate) {
      selectedDate = picked;
      notifyListeners();
    }
  }

  void selectDay(String day) {
    selectedDay = (selectedDay == day) ? null : day;
    notifyListeners();
  }

  void selectTime(String time) {
    selectedTime = (selectedTime == time) ? null : time;
    notifyListeners();
  }

  void onSeeLocation(BuildContext context) {
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text("See Location tapped")));
  }

  void onBookNow(BuildContext context) {
    if (selectedDay == null || selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select both day and time")),
      );
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Booked for $selectedDay at $selectedTime")),
    );
  }
}
