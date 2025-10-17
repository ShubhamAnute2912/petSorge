import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DoctorDetailScreen extends StatefulWidget {
  const DoctorDetailScreen({super.key});

  @override
  State<DoctorDetailScreen> createState() => _DoctorDetailScreenState();
}

class _DoctorDetailScreenState extends State<DoctorDetailScreen> {
  static const Color primaryColor = Color(0xFFF7B267); // Warm Apricot
  static const Color secondaryColor = Color(0xFFDAB49D); // Light Brown
  static const Color backgroundColor = Color(0xFFFFF8F0); // Soft background
  static const Color textColor = Color(0xFF3A3A3A);

  DateTime selectedDate = DateTime.now();
  String? selectedDay;
  String? selectedTime;

  List<String> availableDays = [
    'Fri, 6',
    'Sat, 7',
    'Sun, 8',
    'Mon, 9',
    'Tue, 10',
  ];

  List<String> availableTimes = [
    '09:00',
    '12:00',
    '15:00',
    '18:00',
    '19:30',
  ];

  void _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      builder: (context, child) {
        // Apply primary color to date picker
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: primaryColor,
              onPrimary: Colors.white,
              onSurface: textColor,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: primaryColor, // buttons color
              ),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  void _onSeeLocation() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("See Location tapped")),
    );
  }

  void _onBookNow() {
    if (selectedDay == null || selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please select both day and time")),
      );
      return;
    }

    print("Booked for $selectedDay at $selectedTime");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Booked for $selectedDay at $selectedTime")),
    );
  }

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat('MMMM, yyyy').format(selectedDate);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Fixed Header
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              width: double.infinity,
              color: primaryColor,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () {
                      // Back button disabled
                    },
                  ),
                  Text(
                    "Veterinary",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Icon(Icons.more_vert, color: Colors.transparent), // spacing
                ],
              ),
            ),

            // Scrollable Content
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                ),
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          'https://randomuser.me/api/portraits/women/44.jpg',
                          height: 180,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      SizedBox(height: 16),

                      Text(
                        "Dr. Anna Jhonason",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                      ),
                      Text(
                        "Veterinary Behavioral",
                        style: TextStyle(color: secondaryColor),
                      ),
                      SizedBox(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _infoCard("Experience", "11 years"),
                          _infoCard("Price", "\$250"),
                          _infoCard("Location", "2.5 Km"),
                        ],
                      ),
                      SizedBox(height: 20),

                      Text(
                        "About",
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: textColor),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Dr. Maria Nailis is a highly experienced veterinarian with 11 years of dedicated practice, showcasing a professional and caring attitude toward pets.",
                        style: TextStyle(color: secondaryColor),
                      ),
                      SizedBox(height: 24),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Available Days",
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: textColor),
                          ),
                          Row(
                            children: [
                              Text(
                                formattedDate,
                                style: TextStyle(color: secondaryColor),
                              ),
                              IconButton(
                                onPressed: _selectDate,
                                icon: Icon(Icons.calendar_month,
                                    color: primaryColor),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 12),

                      Wrap(
                        spacing: 10,
                        children: availableDays.map((day) {
                          return ChoiceChip(
                            label: Text(day,
                                style: TextStyle(
                                  color: selectedDay == day
                                      ? Colors.white
                                      : textColor,
                                )),
                            selected: selectedDay == day,
                            onSelected: (selected) {
                              setState(() {
                                selectedDay = selected ? day : null;
                              });
                            },
                            selectedColor: primaryColor,
                            backgroundColor: backgroundColor,
                          );
                        }).toList(),
                      ),
                      SizedBox(height: 24),

                      Text(
                        "Available Time",
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: textColor),
                      ),
                      SizedBox(height: 12),
                      Wrap(
                        spacing: 12,
                        children: availableTimes.map((time) {
                          return ChoiceChip(
                            label: Text(time,
                                style: TextStyle(
                                  color: selectedTime == time
                                      ? Colors.white
                                      : textColor,
                                )),
                            selected: selectedTime == time,
                            onSelected: (selected) {
                              setState(() {
                                selectedTime = selected ? time : null;
                              });
                            },
                            selectedColor: primaryColor,
                            backgroundColor: backgroundColor,
                          );
                        }).toList(),
                      ),
                      SizedBox(height: 24),

                      ElevatedButton(
                        onPressed: _onSeeLocation,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: secondaryColor,
                          foregroundColor: textColor,
                          minimumSize: Size(double.infinity, 48),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text("See Location"),
                      ),
                      SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: _onBookNow,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          foregroundColor: Colors.white,
                          minimumSize: Size(double.infinity, 48),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text("Book Now"),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoCard(String title, String value) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            value,
            style: TextStyle(
              color: primaryColor,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(height: 4),
        Text(
          title,
          style: TextStyle(color: textColor),
        ),
      ],
    );
  }
}