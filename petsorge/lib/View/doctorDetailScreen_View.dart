import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:superx/Controller/fetchPetParentList.dart';
import 'package:superx/Controller/firebaseAuthentication_controller.dart';
import 'package:superx/Model/doctorBookingDatabase.dart';
import 'package:superx/Model/doctorFetchList.dart';
import 'package:superx/Model/fetchParent_Model.dart';
import 'package:superx/View/SignUpScreen_Part1_View.dart';
import 'package:superx/View/doctorview_View.dart';

class DoctorDetailScreen extends StatefulWidget {

  static String docName = _DoctorDetailScreenState.docName!;

  final Doctorfetchlist dc;
   DoctorDetailScreen({super.key, required this.dc});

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

   static String? doctorId;
   static String? docName ;

  @override
  Widget build(BuildContext context) {
    final doctor = widget.dc;
    docName=doctor.name;

   doctorId=doctor.uId;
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
                          doctor.profileImageUrl,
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
  late final Doctorfetchlist dc;
  @override
  State<_BookingBottomSheet> createState() => _BookingBottomSheetState();
}

class _BookingBottomSheetState extends State<_BookingBottomSheet> {
  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);

  //TextEditingController descriptionController = TextEditingController();
  TextEditingController petBreedController = TextEditingController();
  TextEditingController appTypeController = TextEditingController();

  DateTime? selectedDate;
  String? selectedTime;
  String? selectedPetId; // 🐶 to store selected pet ID

  List<Map<String, dynamic>> pets = [];

  final List<String> timeSlots = [
    "8 AM - 10 AM",
    "10 AM - 12 PM",
    "12 PM - 2 PM",
    "2 PM - 4 PM",
    "4 PM - 6 PM",
    "6 PM - 8 PM",
  ];

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final AuthController _authController = AuthController();

  @override
  void initState() {
    super.initState();
    fetchParentPets();
  }

  /// 🐾 Fetch the parent UID & Pets subcollection
  Future<void> fetchParentPets() async {
    try {
      User? currentUser = _authController.getuserinfo();
      if (currentUser == null) {
        log("No logged in user found");
        return;
      }

      // Find the parent document where email or uid matches
      QuerySnapshot parentSnapshot = await _firestore
          .collection("Parents")
          .where("email", isEqualTo: currentUser.email)
          .get();

      if (parentSnapshot.docs.isEmpty) {
        log("Parent not found");
        return;
      }

      final parentDoc = parentSnapshot.docs.first;
      final parentUid = parentDoc.id;

      // Fetch nested pets
      final petsSnapshot = await _firestore
          .collection("Parents")
          .doc(parentUid)
          .collection("Pets")
          .get();

      setState(() {
        pets = petsSnapshot.docs
            .map((doc) => {"id": doc.id, ...doc.data() as Map<String, dynamic>})
            .toList();
      });

      log("Fetched ${pets.length} pets for parent $parentUid");
    } catch (e) {
      log("Error fetching pets: $e");
    }
  }

  /// 📅 Date Picker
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
    if (picked != null) setState(() => selectedDate = picked);
  }

  /// 🩺 Book Appointment
  Future<void> _bookAppointment() async {
    if (appTypeController.text.isEmpty ||
        selectedDate == null ||
        selectedTime == null ||
        selectedPetId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all details and select a pet")),
      );
      log(
        ' $selectedPetId yyy'
        
        +"$selectedDate"+"$selectedTime"
      );
    
    }

    try {

      User? currentUser = _authController.getuserinfo();
      log("${currentUser!.email}");
      if (currentUser == null) return;

      log("$currentUser");

      QuerySnapshot parentSnapshot = await _firestore
          .collection("Parents")
          .where("email", isEqualTo: currentUser.email)
          .get();

      if (parentSnapshot.docs.isEmpty) return;

      final parentDoc = parentSnapshot.docs.first;
      
      final parentUid = parentDoc.id;
      final doctorId=_DoctorDetailScreenState.doctorId;
      

      await _firestore.collection("Appointments").add({
        "fromParentId": parentUid,
        "to":doctorId,
        "petId": selectedPetId,
        "appointmentType": appTypeController.text,
        "petBreed": petBreedController.text,
        "appType": appTypeController.text,
        "date": DateFormat('yyyy-MM-dd').format(selectedDate!),
        "time": selectedTime,
        "timeStamp": Timestamp.now(),
        "isAccepted": null, // ✅ new field
      });

      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Appointment booked successfully!")),
      );
    } catch (e) {
      log("Error booking appointment: $e");
    }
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

            // Appointment Type
            TextField(
              controller: appTypeController,
              decoration: InputDecoration(
                labelText: "Appointment Type",
                filled: true,
                fillColor: const Color(0xFFFFF1E0),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 16),

            // 🐶 Pet Selection
            const Text("Select Pet",
                style: TextStyle(
                    fontWeight: FontWeight.bold, color: textColor, fontSize: 16)),
            const SizedBox(height: 10),

            pets.isEmpty
                ? const Center(child: Text("No pets found"))
                : Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: pets.map((pet) {
                      final isSelected = selectedPetId == pet["id"];
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedPetId = pet["id"];
                            petBreedController.text = pet["breed"] ?? "";
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          width: 120,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? primaryColor.withOpacity(0.8)
                                : backgroundColor,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                                color: isSelected
                                    ? primaryColor
                                    : Colors.grey.shade400),
                          ),
                          child: Column(
                            children: [
                              Text(
                                pet["name"] ?? "Unnamed",
                                style: TextStyle(
                                  color:
                                      isSelected ? Colors.white : textColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                pet["breed"] ?? "",
                                style: TextStyle(
                                    color: isSelected
                                        ? Colors.white70
                                        : Colors.grey.shade700,
                                    fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),

            const SizedBox(height: 16),

            // Date
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  selectedDate == null
                      ? "Select Date"
                      : DateFormat('dd MMM yyyy').format(selectedDate!),
                  style: const TextStyle(fontSize: 16, color: textColor),
                ),
                IconButton(
                  onPressed: _selectDate,
                  icon: const Icon(Icons.calendar_month, color: primaryColor),
                ),
              ],
            ),

            const SizedBox(height: 12),
            const Text("Select Time Slot",
                style: TextStyle(
                    fontWeight: FontWeight.bold, color: textColor, fontSize: 16)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              children: timeSlots.map((slot) {
                final selected = selectedTime == slot;
                return ChoiceChip(
                  label: Text(slot,
                      style: TextStyle(
                          color: selected ? Colors.white : textColor)),
                  selected: selected,
                  selectedColor: primaryColor,
                  onSelected: (value) {
                    setState(() => selectedTime = value ? slot : null);
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 24),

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
}
