import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:superx/Model/accommodator_list_model.dart' hide Accommodator;
import 'package:superx/Model/accommodator.dart';
import '../controller/accommodator_controller.dart';

class AccommodatorDetailScreen extends StatefulWidget {
  final Accommodator accommodator;

  const AccommodatorDetailScreen( {super.key, required this.accommodator});

  @override
  State<AccommodatorDetailScreen> createState() => _AccommodatorDetailScreenState();
}

class _AccommodatorDetailScreenState extends State<AccommodatorDetailScreen> {
  // Your warm color palette 🍑
  static const Color primaryColor = Color(0xFFF7B267); // Warm Apricot
  static const Color secondaryColor = Color(0xFFDAB49D); // Light Brown
  static const Color backgroundColor = Color(0xFFFFF8F0); // Soft background
  static const Color textColor = Color(0xFF3A3A3A);

  String? selectedDay;
  String? selectedTime;

  final _controller = AccommodatorController();

  @override
  Widget build(BuildContext context) {
    final accommodator = widget.accommodator;
    final formattedDate = DateFormat('MMMM, yyyy').format(DateTime.now());

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Header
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

            // Main content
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
                          color: textColor,
                        ),
                      ),
                      Text(
                        accommodator.type,
                        style: const TextStyle(color: secondaryColor),
                      ),
                      const SizedBox(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _infoCard("Price", "₹${accommodator.pricePerNight}/night"),
                          _infoCard("Distance", "${accommodator.distance} Km"),
                          _infoCard("Rating", "${accommodator.rating} ⭐"),
                        ],
                      ),
                      const SizedBox(height: 20),

                      const Text(
                        "About",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: textColor),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        accommodator.description,
                        style: const TextStyle(color: secondaryColor),
                      ),
                      const SizedBox(height: 24),

                      // Available Days
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Available Days",
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: textColor),
                          ),
                          Row(
                            children: [
                              Text(
                                formattedDate,
                                style: const TextStyle(color: secondaryColor),
                              ),
                              const Icon(Icons.calendar_month, color: primaryColor),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      Wrap(
                        spacing: 10,
                        children: accommodator.availableDays.map((day) {
                          return ChoiceChip(
                            label: Text(
                              day,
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
                      ),
                      const SizedBox(height: 24),

                      const Text(
                        "Available Time",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: textColor),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 12,
                        children: accommodator.availableTimes.map((time) {
                          return ChoiceChip(
                            label: Text(
                              time,
                              style: TextStyle(
                                color: selectedTime == time ? Colors.white : textColor,
                              ),
                            ),
                            selected: selectedTime == time,
                            onSelected: (selected) => setState(() => selectedTime = selected ? time : null),
                            selectedColor: primaryColor,
                            backgroundColor: backgroundColor,
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 24),

                      // Buttons
                      ElevatedButton(
                        onPressed: () => _controller.seeLocation(context, accommodator),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: secondaryColor,
                          foregroundColor: textColor,
                          minimumSize: const Size(double.infinity, 48),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text("See Location"),
                      ),
                      const SizedBox(height: 12),
                 ElevatedButton(
                  onPressed: () {
                    if (selectedDay == null || selectedTime == null) {
                       ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Please select both day and time")),
                         );
                      return;
                       }
                     _controller.navigateToBookingForm(context, accommodator, selectedDay!, selectedTime!);
                      },
                     style: ElevatedButton.styleFrom(
                     backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 48),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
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
        Text(
          title,
          style: const TextStyle(color: textColor),
        ),
      ],
    );
  }
}
