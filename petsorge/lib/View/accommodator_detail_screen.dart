import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
<<<<<<< HEAD
//import 'package:superx/Model/accommodator_list_model.dart' hide Accommodator;
import 'package:superx/Model/accommodator.dart';
import 'package:superx/Model/fetchAccommodatorList.dart';
import '../Controller/accommodator_controller.dart';
=======
import '../Model/accommodator.dart';
import '../controller/accommodator_controller.dart';
>>>>>>> 440a3536ca9d68d71b6fa06d409281a416adf94c

class AccommodatorDetailScreen extends StatefulWidget {
  final fetchAccommodatorList accommodator;

  const AccommodatorDetailScreen({super.key, required this.accommodator});

  @override
  State<AccommodatorDetailScreen> createState() =>
      _AccommodatorDetailScreenState();
}

class _AccommodatorDetailScreenState extends State<AccommodatorDetailScreen> {
  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);

  final _controller = AccommodatorController();

  DateTime? selectedDate;
  String? selectedTime;

  Future<void> _pickDate(BuildContext context) async {
    final now = DateTime.now();
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? now,
      firstDate: now,
      lastDate: DateTime(now.year + 1),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(
            primary: primaryColor,
            onPrimary: Colors.white,
            onSurface: textColor,
          ),
        ),
        child: child!,
      ),
    );

    if (pickedDate != null) {
      setState(() => selectedDate = pickedDate);
    }
  }

  @override
  Widget build(BuildContext context) {
    final accommodator = widget.accommodator;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              width: double.infinity,
              color: primaryColor,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Text(
                    "Pet Accommodation",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Icon(Icons.more_vert, color: Colors.transparent),
                ],
              ),
            ),

            // 🏠 Content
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
                      // 📸 Image
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          accommodator.imageUrl,
                          height: 180,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 16),

                      Text(
                        accommodator.name,
                        style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: textColor),
                      ),
                      Text(accommodator.type,
                          style: const TextStyle(color: secondaryColor)),
                      const SizedBox(height: 20),

                      // 💰 Price, Distance, Rating
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
<<<<<<< HEAD
                          //_infoCard("Price", "₹${accommodator.pricePerNight}/night"),
=======
                          _infoCard("Price",
                              "₹${accommodator.pricePerNight}/night"),
>>>>>>> 440a3536ca9d68d71b6fa06d409281a416adf94c
                          _infoCard("Distance", "${accommodator.distance} Km"),
                          _infoCard("Rating", "${accommodator.rating} ⭐"),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // 📖 About
                      const Text(
                        "About",
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: textColor),
                      ),
                      const SizedBox(height: 8),
<<<<<<< HEAD
                      // Text(
                      //   accommodator.description,
                      //   style: const TextStyle(color: secondaryColor),
                      // ),
                      // const SizedBox(height: 24),
=======
                      Text(accommodator.description,
                          style: const TextStyle(color: secondaryColor)),
                      const SizedBox(height: 24),
>>>>>>> 440a3536ca9d68d71b6fa06d409281a416adf94c

                      // 🗓️ Pick Date
                      const Text(
                        "Select Date",
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: textColor),
                      ),
                      const SizedBox(height: 12),
                      GestureDetector(
                        onTap: () => _pickDate(context),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 14),
                          decoration: BoxDecoration(
                            color: backgroundColor,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: secondaryColor),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                selectedDate == null
                                    ? "Tap to pick a date"
                                    : DateFormat('EEEE, MMMM d, yyyy')
                                        .format(selectedDate!),
                                style: const TextStyle(
                                    color: textColor, fontSize: 15),
                              ),
                              const Icon(Icons.calendar_today,
                                  color: primaryColor),
                            ],
                          ),
<<<<<<< HEAD
                        ],
                      ),

                      const SizedBox(height: 12),

                      Wrap(
                        spacing: 10,
                        children: accommodator.availableDays.map((day) {
                          return ChoiceChip(
                            label: Text( day,
                              style: TextStyle(
                                color: selectedDay == day ? Colors.white : textColor,
                              ),
                            ),
                            selected: selectedDay == day,
                            onSelected: (selected) => setState(() => selectedDay = selected ? day : null),
                            selectedColor: primaryColor,
                            backgroundColor: backgroundColor,
                          );
                        }).toList(),
=======
                        ),
>>>>>>> 440a3536ca9d68d71b6fa06d409281a416adf94c
                      ),

                      const SizedBox(height: 24),

                      // ⏰ Available Time
                      const Text(
                        "Select Time",
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: textColor),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 10,
                        children: accommodator.availableTimes.map((time) {
                          return ChoiceChip(
                            label: Text(
                              time,
                              style: TextStyle(
                                color: selectedTime == time
                                    ? Colors.white
                                    : textColor,
                              ),
                            ),
                            selected: selectedTime == time,
                            onSelected: (selected) {
                              setState(() => selectedTime =
                                  selected ? time : null);
                            },
                            selectedColor: primaryColor,
                            backgroundColor: backgroundColor,
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 24),

<<<<<<< HEAD
                      
=======
                      // 📍 See Location
                      ElevatedButton(
                        onPressed: () =>
                            _controller.seeLocation(context, accommodator),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: secondaryColor,
                          foregroundColor: textColor,
                          minimumSize: const Size(double.infinity, 48),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text("See Location"),
                      ),
>>>>>>> 440a3536ca9d68d71b6fa06d409281a416adf94c
                      const SizedBox(height: 12),

                      // 🧾 Book Stay
                      ElevatedButton(
                        onPressed: () {
                          if (selectedDate == null || selectedTime == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text(
                                      "Please select both date and time")),
                            );
                            return;
                          }

                          final formattedDay = DateFormat(
                                  'EEEE, MMMM d, yyyy')
                              .format(selectedDate!);

                          _controller.navigateToBookingForm(
                            context,
                            accommodator,
                            formattedDay,
                            selectedTime!,
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 48),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text("Book Stay"),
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
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            value,
            style: const TextStyle(
              color: primaryColor,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(title, style: const TextStyle(color: textColor)),
      ],
    );
  }
}
