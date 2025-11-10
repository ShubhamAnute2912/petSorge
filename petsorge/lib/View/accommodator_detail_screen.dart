import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:superx/Controller/firebaseAuthentication_controller.dart';
import 'package:superx/Model/fetchAccommodatorList.dart';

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

  void _onBookStay() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: backgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) => _BookingBottomSheet(
        accommodatorId: widget.accommodator.uId,
        userType: widget.accommodator.type,
        name: widget.accommodator.name,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final accommodator = widget.accommodator;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              width: double.infinity,
              color: primaryColor,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                      icon:
                          const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context)),
                  const Text(
                    "Pet Accommodation",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),
                  const Icon(Icons.more_vert, color: Colors.transparent),
                ],
              ),
            ),

            // Body
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(32))),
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
                            color: textColor),
                      ),
                      Text(
                        accommodator.type,
                        style: const TextStyle(color: secondaryColor),
                      ),
                      const SizedBox(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _infoCard("Distance",
                              "${accommodator.distance ?? 2.5} km"),
                          _infoCard("Rating",
                              "${accommodator.rating ?? 4.5} ⭐"),
                        ],
                      ),
                      const SizedBox(height: 20),

                      ElevatedButton(
                        onPressed: _onBookStay,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 48),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text("Book Stay"),
                      )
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
  final String accommodatorId;
  final String userType;
  final String name;

  const _BookingBottomSheet({
    required this.accommodatorId,
    required this.userType,
    required this.name,
  });

  @override
  State<_BookingBottomSheet> createState() => _BookingBottomSheetState();
}

class _BookingBottomSheetState extends State<_BookingBottomSheet> {
  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);

  final TextEditingController descriptionController = TextEditingController();
  DateTime? selectedDate;
  String? selectedTime;
  String? selectedPetId;
  String? selectedPetName;

  List<Map<String, dynamic>> pets = [];

  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final FirebaseAuth auth = FirebaseAuth.instance;

  final List<String> timeSlots = [
    "Morning (8 AM - 12 PM)",
    "Afternoon (12 PM - 4 PM)",
    "Evening (4 PM - 8 PM)",
  ];

  @override
  void initState() {
    super.initState();
    fetchParentPets();
  }

  Future<void> fetchParentPets() async {
    try {
      AuthController authController = AuthController();
      User? currentUser = authController.getuserinfo();
      if (currentUser == null) {
        log("No logged in user found");
        return;
      }

      // Find the parent document where email or uid matches
      QuerySnapshot parentSnapshot = await firestore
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
      final petsSnapshot = await firestore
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

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(primary: primaryColor),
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

  Future<void> _bookStay() async {
    if (selectedDate == null || selectedTime == null || selectedPetId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    try {
      final user = auth.currentUser;
      if (user == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("User not logged in")),
        );
        return;
      }

      final parentSnap = await firestore
          .collection('Parents')
          .where('email', isEqualTo: user.email)
          .limit(1)
          .get();

      if (parentSnap.docs.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Parent record not found")),
        );
        return;
      }

      final parentDoc = parentSnap.docs.first;
      final parentId = parentDoc.id;

      await firestore.collection("Appointments").add({
        'userType': "Accommodator",
        'accommodatorName': widget.name,
        'name': selectedPetName,
        "fromParentId": parentId,
        "to": widget.accommodatorId,
        "petId": selectedPetId,
        "appointmentType": "Stay Booking",
        "appType": descriptionController.text.trim(),
        "date": DateFormat('yyyy-MM-dd').format(selectedDate!),
        "time": selectedTime,
        "timeStamp": Timestamp.now(),
        "isAccepted": null,
      });

      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Stay booked successfully!")),
      );
    } catch (e, st) {
      log("Error booking stay: $e\n$st");
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Booking failed")));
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
                "Book Stay",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: textColor),
              ),
            ),
            const SizedBox(height: 20),

            const Text("Select Pet",
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: textColor,
                    fontSize: 16)),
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
                            selectedPetName = pet["name"];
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
                                  color: isSelected
                                      ? Colors.white
                                      : textColor,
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

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  selectedDate == null
                      ? "Select Date"
                      : DateFormat('dd MMM yyyy').format(selectedDate!),
                  style: const TextStyle(
                      fontSize: 16,
                      color: textColor,
                      fontWeight: FontWeight.w500),
                ),
                IconButton(
                  onPressed: _selectDate,
                  icon:
                      const Icon(Icons.calendar_month, color: primaryColor),
                )
              ],
            ),
            const SizedBox(height: 12),

            const Text(
              "Select Time Slot",
              style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: textColor,
                  fontSize: 16),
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

            ElevatedButton(
              onPressed: _bookStay,
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15)),
              ),
              child: const Text("Book Stay"),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
