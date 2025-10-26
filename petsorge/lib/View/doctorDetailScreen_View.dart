import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:superx/Model/doctorBookingDatabase.dart';
import 'package:superx/Model/doctorFetchList.dart';
import 'package:superx/View/SignUpScreen_Part1_View.dart';
import 'package:superx/View/doctorview_View.dart';

class DoctorDetailScreen extends StatefulWidget {

  final Doctorfetchlist dc;
  const DoctorDetailScreen({super.key, required this.dc});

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
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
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
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: backgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return _BookingBottomSheet();
      },
    );
  }

  // final _controller = 

  @override
  Widget build(BuildContext context) {
    final doctor = widget.dc;
    final formattedDate = DateFormat('MMMM, yyyy').format(selectedDate);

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
                children: const [
                  Icon(Icons.arrow_back, color: Colors.white),
                  Text(
                    "Veterinary",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),
                  Icon(Icons.more_vert, color: Colors.transparent),
                ],
              ),
            ),

            // Body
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
                          doctor.imageUrl,
                          height: 180,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 16),

                       Text(
                        doctor.name,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                      ),
                      const Text(
                        "Veterinary Behavioral",
                        style: TextStyle(color: secondaryColor),
                      ),
                      const SizedBox(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _infoCard("Experience", doctor.experienceYears),
                          _infoCard("Price", "350rs"),
                          _infoCard("Location", "2.5 Km"),
                        ],
                      ),
                      const SizedBox(height: 20),

                      const Text(
                        "Clinic Name",
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: textColor),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        doctor.clinicName,
                        style: TextStyle(color: secondaryColor),
                      ),
                      const SizedBox(height: 24),

                      ElevatedButton(
                        onPressed: _onSeeLocation,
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
                        onPressed: _onBookNow,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 48),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text("Book Now"),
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

class _BookingBottomSheet extends StatefulWidget {
  @override
  State<_BookingBottomSheet> createState() => _BookingBottomSheetState();
}

class _BookingBottomSheetState extends State<_BookingBottomSheet> {
  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);

  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController petBreedController = TextEditingController();

  DateTime? selectedDate;
  String? selectedTime;

  List<String> timeSlots = [
    "8 AM - 10 AM",
    "10 AM - 12 PM",
    "12 PM - 2 PM",
    "2 PM - 4 PM",
    "4 PM - 6 PM",
    "6 PM - 8 PM",
  ];

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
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
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  void _bookAppointment() {
    if (descriptionController.text.isEmpty ||
        petBreedController.text.isEmpty ||
        selectedDate == null ||
        selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all details")),
      );
      return;
    }

    // addAppointment();

    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "Appointment booked for ${DateFormat('dd MMM yyyy').format(selectedDate!)} at $selectedTime",
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                height: 5,
                width: 50,
                margin: const EdgeInsets.only(bottom: 18),
                decoration: BoxDecoration(
                  color: secondaryColor,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const Center(
              child: Text(
                "Book Appointment",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: textColor),
              ),
            ),
            const SizedBox(height: 20),

            // Description
            TextField(
              controller: descriptionController,
              decoration: InputDecoration(
                labelText: "Appointment Type (e.g. Serious, Normal, Checkup)",
                filled: true,
                fillColor: const Color(0xFFFFF1E0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Pet Breed
            TextField(
              controller: petBreedController,
              decoration: InputDecoration(
                labelText: "Pet Breed",
                filled: true,
                fillColor: const Color(0xFFFFF1E0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Date Picker
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  selectedDate == null
                      ? "Select Date"
                      : DateFormat('dd MMM yyyy').format(selectedDate!),
                  style: const TextStyle(
                      fontSize: 16, color: textColor, fontWeight: FontWeight.w500),
                ),
                IconButton(
                  onPressed: _selectDate,
                  icon: const Icon(Icons.calendar_month, color: primaryColor),
                )
              ],
            ),
            const SizedBox(height: 12),

            // Time Slots
            const Text(
              "Select Time Slot",
              style: TextStyle(
                  fontWeight: FontWeight.w600, color: textColor, fontSize: 16),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: timeSlots.map((slot) {
                final selected = selectedTime == slot;
                return ChoiceChip(
                  label: Text(slot,
                      style: TextStyle(
                          color: selected ? Colors.white : textColor)),
                  selected: selected,
                  selectedColor: primaryColor.withOpacity(0.8),
                  onSelected: (value) {
                    setState(() {
                      selectedTime = value ? slot : null;
                    });
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 24),

            // Booking Button
            ElevatedButton(
              onPressed: _bookAppointment,
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15)),
              ),
              child: const Text("Book Appointment"),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // addAppointment(){
  //   Doctorbookingdatabase(
  //     from: SignUpPart1ViewState.sharedName!,
  //     time: selectedTime!,
  //     to: ,
  //     date: ,
  //     petBreed: ,
  //     priority: descriptionController.text);
  // }
}
