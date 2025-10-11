import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TrainerDetailScreen extends StatefulWidget {
  const TrainerDetailScreen({super.key});

  @override
  State<TrainerDetailScreen> createState() => _TrainerDetailScreenState();
}

class _TrainerDetailScreenState extends State<TrainerDetailScreen> {
  static const Color primaryColor = Color(0xFFF7B267); // Warm Apricot
  static const Color secondaryColor = Color(0xFFDAB49D); // Light Brown
  static const Color backgroundColor = Color(0xFFFFF8F0); // Soft background
  static const Color textColor = Color(0xFF3A3A3A);
  static const Color accentTextColor = Color.fromARGB(255, 150, 123, 106);

  DateTime selectedDate = DateTime.now();
  String? selectedDay;
  String? selectedTime;

  List<String> availableDays = [
    'Wed, 4',
    'Thu, 5',
    'Fri, 6',
    'Sat, 7',
    'Sun, 8',
  ];

  List<String> availableTimes = [
    '08:00',
    '10:30',
    '14:00',
    '16:30',
    '19:00',
  ];

  // Example trainer videos (thumbnails + titles)
  final List<Map<String, String>> trainerVideos = [
    {
      "title": "Basic Obedience Training",
      "thumbnail": "https://img.youtube.com/vi/1Q8fG0TtVAY/0.jpg"
    },
    {
      "title": "Stop Barking Tips",
      "thumbnail": "https://img.youtube.com/vi/5z8W9h5oFJ8/0.jpg"
    },
    {
      "title": "Agility Course Basics",
      "thumbnail": "https://img.youtube.com/vi/BHACKCNDMW8/0.jpg"
    },
  ];

  void _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: primaryColor,
              onPrimary: Colors.white,
              onSurface: textColor,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: primaryColor,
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
      const SnackBar(content: Text("See Location tapped")),
    );
  }

  void _onBookNow() {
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
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              width: double.infinity,
              color: backgroundColor,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Pet Trainer",
                    style: TextStyle(
                      color: accentTextColor,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Icon(Icons.more_vert, color: Colors.transparent),
                ],
              ),
            ),

            // Scrollable Content
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.network(
                          'https://randomuser.me/api/portraits/men/32.jpg',
                          height: 200,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 20),

                      Text(
                        "Mr. John Carter",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                      ),
                      Text(
                        "Certified Pet Trainer",
                        style: TextStyle(
                          color: accentTextColor,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _infoCard("Experience", "7 yrs"),
                          _infoCard("Price", "\$120"),
                          _infoCard("Distance", "1.8 Km"),
                        ],
                      ),
                      const SizedBox(height: 28),

                      Text(
                        "About",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: textColor,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "John Carter is a professional pet trainer with 7 years of experience in obedience training, behavior correction, and agility training. He helps pets build discipline and trust with their owners.",
                        style: TextStyle(
                          color: accentTextColor,
                          fontSize: 15,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 28),

                      // Trainer Videos Section
                      Text(
                        "Trainer Videos",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: textColor,
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 160,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: trainerVideos.length,
                          separatorBuilder: (_, __) => const SizedBox(width: 12),
                          itemBuilder: (context, index) {
                            final video = trainerVideos[index];
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.network(
                                    video["thumbnail"]!,
                                    width: 220,
                                    height: 120,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                SizedBox(
                                  width: 220,
                                  child: Text(
                                    video["title"]!,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: textColor,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 28),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Available Days",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: textColor,
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                formattedDate,
                                style: TextStyle(
                                  color: secondaryColor,
                                  fontSize: 14,
                                ),
                              ),
                              IconButton(
                                onPressed: _selectDate,
                                icon: Icon(
                                  Icons.calendar_month,
                                  color: accentTextColor,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),

                      Wrap(
                        spacing: 10,
                        children: availableDays.map((day) {
                          return ChoiceChip(
                            label: Text(
                              day,
                              style: TextStyle(
                                fontSize: 15,
                                color: selectedDay == day
                                    ? Colors.white
                                    : textColor,
                              ),
                            ),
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
                      const SizedBox(height: 28),

                      Text(
                        "Available Time",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: textColor,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 12,
                        children: availableTimes.map((time) {
                          return ChoiceChip(
                            label: Text(
                              time,
                              style: TextStyle(
                                fontSize: 15,
                                color: selectedTime == time
                                    ? Colors.white
                                    : textColor,
                              ),
                            ),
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
                      const SizedBox(height: 32),

                      ElevatedButton(
                        onPressed: _onSeeLocation,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: secondaryColor,
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 52),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          "See Location",
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                      const SizedBox(height: 14),
                      ElevatedButton(
                        onPressed: _onBookNow,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: accentTextColor,
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 52),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          "Book Now",
                          style: TextStyle(fontSize: 16),
                        ),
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
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(
            value,
            style: TextStyle(
              color: accentTextColor,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          title,
          style: TextStyle(
            color: textColor,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
