// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:superx/Model/fetchTrainerList.dart';

// class TrainerDetailScreen extends StatefulWidget {
//   final fetchTrainerList trainer;
//   const TrainerDetailScreen({super.key, required this.trainer});

//   @override
//   State<TrainerDetailScreen> createState() => _TrainerDetailScreenState();
// }

// class _TrainerDetailScreenState extends State<TrainerDetailScreen> {
//   static const Color primaryColor = Color(0xFFF7B267);
//   static const Color secondaryColor = Color(0xFFDAB49D);
//   static const Color backgroundColor = Color(0xFFFFF8F0);
//   static const Color textColor = Color(0xFF3A3A3A);

//   DateTime selectedDate = DateTime.now();

//   void _onSeeLocation() {
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("See Location tapped")),
//     );
//   }

//   void _onBookNow() {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: backgroundColor,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
//       ),
//       builder: (context) => const _BookingBottomSheet(),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final trainer = widget.trainer;

//     return Scaffold(
//       backgroundColor: backgroundColor,
//       body: SafeArea(
//         child: Column(
//           children: [
//             // Header
//             Container(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//               width: double.infinity,
//               color: primaryColor,
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: const [
//                   Icon(Icons.arrow_back, color: Colors.white),
//                   Text(
//                     "Trainer Details",
//                     style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold),
//                   ),
//                   Icon(Icons.more_vert, color: Colors.transparent),
//                 ],
//               ),
//             ),

//             // Body
//             Expanded(
//               child: Container(
//                 decoration: const BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
//                 ),
//                 child: SingleChildScrollView(
//                   padding: const EdgeInsets.all(20),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       ClipRRect(
//                         borderRadius: BorderRadius.circular(12),
//                         child: Image.network(
//                           trainer.imageUrl,
//                           height: 180,
//                           width: double.infinity,
//                           fit: BoxFit.cover,
//                         ),
//                       ),
//                       const SizedBox(height: 16),

//                       Text(
//                         trainer.name,
//                         style: const TextStyle(
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold,
//                           color: textColor,
//                         ),
//                       ),
//                       Text(
//                         trainer.specialty,
//                         style: const TextStyle(color: secondaryColor),
//                       ),
//                       const SizedBox(height: 20),

//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceAround,
//                         children: [
//                           _infoCard("Experience", "${trainer.experienceYears} yrs"),
//                           _infoCard("Price", "₹ ${trainer.price} "),
//                           _infoCard("Distance", "${trainer.distance ?? 2.5} km"),
//                         ],
//                       ),
//                       const SizedBox(height: 20),

//                       const Text(
//                         "Training Center Name",
//                         style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                             color: textColor),
//                       ),
//                       const SizedBox(height: 8),
//                       Text(
//                         trainer.name,
//                         style: const TextStyle(color: secondaryColor),
//                       ),
//                       const SizedBox(height: 24),

//                       ElevatedButton(
//                         onPressed: _onSeeLocation,
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: secondaryColor,
//                           foregroundColor: textColor,
//                           minimumSize: const Size(double.infinity, 48),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                         ),
//                         child: const Text("See Location"),
//                       ),
//                       const SizedBox(height: 12),
//                       ElevatedButton(
//                         onPressed: _onBookNow,
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: primaryColor,
//                           foregroundColor: Colors.white,
//                           minimumSize: const Size(double.infinity, 48),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                         ),
//                         child: const Text("Book Now"),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _infoCard(String title, String value) {
//     return Column(
//       children: [
//         Container(
//           padding: const EdgeInsets.all(12),
//           decoration: BoxDecoration(
//             color: backgroundColor,
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Text(
//             value,
//             style: const TextStyle(
//               color: primaryColor,
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//         const SizedBox(height: 4),
//         Text(title, style: const TextStyle(color: textColor)),
//       ],
//     );
//   }
// }

// class _BookingBottomSheet extends StatefulWidget {
//   const _BookingBottomSheet();

//   @override
//   State<_BookingBottomSheet> createState() => _BookingBottomSheetState();
// }

// class _BookingBottomSheetState extends State<_BookingBottomSheet> {
//   static const Color primaryColor = Color(0xFFF7B267);
//   static const Color secondaryColor = Color(0xFFDAB49D);
//   static const Color backgroundColor = Color(0xFFFFF8F0);
//   static const Color textColor = Color(0xFF3A3A3A);

//   final TextEditingController descriptionController = TextEditingController();
//   final TextEditingController petBreedController = TextEditingController();

//   DateTime? selectedDate;
//   String? selectedTime;

//   final List<String> timeSlots = [
//     "8 AM - 10 AM",
//     "10 AM - 12 PM",
//     "12 PM - 2 PM",
//     "2 PM - 4 PM",
//     "4 PM - 6 PM",
//     "6 PM - 8 PM",
//   ];

//   Future<void> _selectDate() async {
//     final DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime.now(),
//       lastDate: DateTime(2030),
//       builder: (context, child) {
//         return Theme(
//           data: Theme.of(context).copyWith(
//             colorScheme: const ColorScheme.light(
//               primary: primaryColor,
//               onPrimary: Colors.white,
//               onSurface: textColor,
//             ),
//           ),
//           child: child!,
//         );
//       },
//     );
//     if (picked != null) {
//       setState(() {
//         selectedDate = picked;
//       });
//     }
//   }

//   void _bookSession() {
//     if (descriptionController.text.isEmpty ||
//         petBreedController.text.isEmpty ||
//         selectedDate == null ||
//         selectedTime == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Please fill all details")),
//       );
//       return;
//     }

//     Navigator.pop(context);
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(
//           "Training booked for ${DateFormat('dd MMM yyyy').format(selectedDate!)} at $selectedTime",
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding:
//           EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
//       child: SingleChildScrollView(
//         padding: const EdgeInsets.all(22),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Center(
//               child: Container(
//                 height: 5,
//                 width: 50,
//                 margin: const EdgeInsets.only(bottom: 18),
//                 decoration: BoxDecoration(
//                   color: secondaryColor,
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//             ),
//             const Center(
//               child: Text(
//                 "Book Training Session",
//                 style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                     color: textColor),
//               ),
//             ),
//             const SizedBox(height: 20),

//             TextField(
//               controller: descriptionController,
//               decoration: InputDecoration(
//                 labelText: "Training Type (e.g. Obedience, Agility)",
//                 filled: true,
//                 fillColor: const Color(0xFFFFF1E0),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(15),
//                   borderSide: BorderSide.none,
//                 ),
//               ),
//             ),
//             const SizedBox(height: 16),

//             TextField(
//               controller: petBreedController,
//               decoration: InputDecoration(
//                 labelText: "Pet Breed",
//                 filled: true,
//                 fillColor: const Color(0xFFFFF1E0),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(15),
//                   borderSide: BorderSide.none,
//                 ),
//               ),
//             ),
//             const SizedBox(height: 16),

//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   selectedDate == null
//                       ? "Select Date"
//                       : DateFormat('dd MMM yyyy').format(selectedDate!),
//                   style: const TextStyle(
//                       fontSize: 16, color: textColor, fontWeight: FontWeight.w500),
//                 ),
//                 IconButton(
//                   onPressed: _selectDate,
//                   icon: const Icon(Icons.calendar_month, color: primaryColor),
//                 )
//               ],
//             ),
//             const SizedBox(height: 12),

//             const Text(
//               "Select Time Slot",
//               style: TextStyle(
//                   fontWeight: FontWeight.w600, color: textColor, fontSize: 16),
//             ),
//             const SizedBox(height: 10),
//             Wrap(
//               spacing: 8,
//               runSpacing: 8,
//               children: timeSlots.map((slot) {
//                 final selected = selectedTime == slot;
//                 return ChoiceChip(
//                   label: Text(slot,
//                       style: TextStyle(
//                           color: selected ? Colors.white : textColor)),
//                   selected: selected,
//                   selectedColor: primaryColor.withOpacity(0.8),
//                   onSelected: (value) {
//                     setState(() {
//                       selectedTime = value ? slot : null;
//                     });
//                   },
//                 );
//               }).toList(),
//             ),
//             const SizedBox(height: 24),

//             ElevatedButton(
//               onPressed: _bookSession,
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: primaryColor,
//                 foregroundColor: Colors.white,
//                 minimumSize: const Size(double.infinity, 50),
//                 shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(15)),
//               ),
//               child: const Text("Book Session"),
//             ),
//             const SizedBox(height: 20),
//           ],
//         ),
//       ),
//     );
//   }
// }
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
  State<AccommodatorDetailScreen> createState() => _AccommodatorDetailScreenState();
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
      builder: (context) {
        return _BookingBottomSheet(
          accommodatorId: widget.accommodator.uId,
          name: widget.accommodator.name,
          userType: widget.accommodator.type,
        );
      },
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
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              width: double.infinity,
              color: primaryColor,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context)),
                  const Text(
                    "Pet Accommodation",
                    style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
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
                    borderRadius: BorderRadius.vertical(top: Radius.circular(32))),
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
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: textColor),
                      ),
                      Text(
                        accommodator.type,
                        style: const TextStyle(color: secondaryColor),
                      ),
                      const SizedBox(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _infoCard("Distance", "${accommodator.distance} km"),
                          _infoCard("Rating", "${accommodator.rating} ⭐"),
                        ],
                      ),
                      const SizedBox(height: 20),

                      ElevatedButton(
                        onPressed: _onBookStay,
                        style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            foregroundColor: Colors.white,
                            minimumSize: const Size(double.infinity, 48),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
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
          child: Text(value,
              style: const TextStyle(color: primaryColor, fontSize: 16, fontWeight: FontWeight.bold)),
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

  const _BookingBottomSheet({required this.accommodatorId, required this.userType, required this.name});

  @override
  State<_BookingBottomSheet> createState() => _BookingBottomSheetState();
}

class _BookingBottomSheetState extends State<_BookingBottomSheet> {
  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);

  DateTime? selectedDate;
  String? selectedTime;
  String? selectedPetId;
  String? selectedPetName;

  List<Map<String, dynamic>> pets = [];

  final TextEditingController requestController = TextEditingController();

  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final FirebaseAuth auth = FirebaseAuth.instance;

  List<String> timeSlots = [
    "Morning (8 AM - 12 PM)",
    "Afternoon (12 PM - 4 PM)",
    "Evening (4 PM - 8 PM)",
  ];

  @override
  void initState() {
    super.initState();
    fetchUserPets();
  }

  Future<void> fetchUserPets() async {
    final user = auth.currentUser;
    if (user == null) return;

    try {
      final snapshot = await firestore
          .collection("Parents")
          .doc(user.email)
          .collection("Pets")
          .get();

      pets = snapshot.docs.map((doc) => {
            "id": doc.id,
            "name": doc['petName'],
          }).toList();

      setState(() {});
    } catch (e) {
      log("Error loading pets: $e");
    }
  }

  Future<void> _selectDate() async {
    DateTime now = DateTime.now();
    final picked = await showDatePicker(
        context: context,
        initialDate: now,
        firstDate: now,
        lastDate: DateTime(2030),
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: const ColorScheme.light(primary: primaryColor),
            ),
            child: child!,
          );
        });

    if (picked != null) {
      setState(() => selectedDate = picked);
    }
  }

  void _confirmBooking() async {
    if (selectedDate == null || selectedTime == null || selectedPetId == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Please fill all fields")));
      return;
    }

    final user = auth.currentUser;
    if (user == null) return;

    final booking = {
      "petId": selectedPetId,
      "petName": selectedPetName,
      "date": selectedDate,
      "time": selectedTime,
      "request": requestController.text,
      "parentEmail": user.email,
      "status": "Pending",
      "accommodatorName": widget.name,
      "accommodatorId": widget.accommodatorId,
      "timestamp": FieldValue.serverTimestamp()
    };

    await firestore
        .collection("AccommodatorBookings")
        .add(booking);

    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Booking Request Sent Successfully ✅")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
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
              child: Text("Book Stay", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 20),

            DropdownButtonFormField(
              decoration: const InputDecoration(labelText: "Select Pet"),
              items: pets.map((pet) {
                return DropdownMenuItem(
                  value: pet["id"],
                  child: Text(pet["name"]),
                );
              }).toList(),
              onChanged: (val) {
                var pet = pets.firstWhere((e) => e["id"] == val);
                setState(() {
                  selectedPetId = val.toString();
                  selectedPetName = pet["name"];
                });
              },
            ),
            const SizedBox(height: 12),

            // Date Picker
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(selectedDate == null
                    ? "Select Date"
                    : DateFormat('dd MMM yyyy').format(selectedDate!)),
                IconButton(
                  icon: const Icon(Icons.calendar_today, color: primaryColor),
                  onPressed: _selectDate,
                )
              ],
            ),

            const SizedBox(height: 12),
            const Text("Select Time Slot", style: TextStyle(fontWeight: FontWeight.bold)),
            Wrap(
              spacing: 8,
              children: timeSlots.map((slot) {
                final selected = selectedTime == slot;
                return ChoiceChip(
                  label: Text(slot, style: TextStyle(color: selected ? Colors.white : textColor)),
                  selected: selected,
                  selectedColor: primaryColor,
                  onSelected: (val) => setState(() => selectedTime = slot),
                );
              }).toList(),
            ),

            const SizedBox(height: 12),
            TextField(
              controller: requestController,
              decoration: const InputDecoration(labelText: "Special Request (optional)"),
            ),

            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _confirmBooking,
              style: ElevatedButton.styleFrom(backgroundColor: primaryColor),
              child: const Text("Confirm Booking"),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
