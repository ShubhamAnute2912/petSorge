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
import 'package:superx/Model/fetchTrainerList.dart'; // keep your existing model import

class TrainerDetailScreen extends StatefulWidget {
  final fetchTrainerList trainer;
  const TrainerDetailScreen({super.key, required this.trainer});

  @override
  State<TrainerDetailScreen> createState() => _TrainerDetailScreenState();
}

class _TrainerDetailScreenState extends State<TrainerDetailScreen> {
  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);

  DateTime selectedDate = DateTime.now();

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
      builder: (context) => _BookingBottomSheet(trainerId: widget.trainer.uId,userType: widget.trainer.userType,name:widget.trainer.name),
    );
  }
 String? trainerId;

  @override
  Widget build(BuildContext context) {
    final trainer = widget.trainer;
    trainerId=trainer.uId;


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
                    "Trainer Details",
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
                          trainer.profileImageUrl,
                          height: 180,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 16),

                      Text(
                        trainer.name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                      ),
                      Text(
                        trainer.specialty,
                        style: const TextStyle(color: secondaryColor),
                      ),
                      const SizedBox(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _infoCard("Experience", "${trainer.experienceYears} yrs"),
                          _infoCard("Price", "₹ ${trainer.price} "),
                          _infoCard("Distance", "${trainer.distance ?? 2.5} km"),
                        ],
                      ),
                      const SizedBox(height: 20),

                      const Text(
                        "Training Center Name",
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: textColor),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        trainer.name,
                        style: const TextStyle(color: secondaryColor),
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

/// Booking bottom sheet for Trainer (keeps the same UI as your Trainer code)
class _BookingBottomSheet extends StatefulWidget {
  final String trainerId;
    final String userType;
      final String name;
  const _BookingBottomSheet({super.key, required this.trainerId,required this.userType,required this.name});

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
  String? selectedPetId;
  String? selectedPetname;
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
  final FirebaseAuth _auth = FirebaseAuth.instance;
   void initState() {
    super.initState();
    fetchParentPets();
  }

   Future<void> fetchParentPets() async {
    try {
      
      AuthController _authController=AuthController();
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

  Future<void> _bookSession() async {
    // validation (keeps same UX as original)
    if (descriptionController.text.isEmpty ||
        petBreedController.text.isEmpty ||
        selectedDate == null ||
        selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all details")),
        
      );
      return;
    }

    try {
      final user = _auth.currentUser;
      if (user == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("User not logged in")),
        );
        return;
      }

      // fetch parent document by email (parent 'name' field is "name")
      final parentSnap = await _firestore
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
      DocumentSnapshot parentDocument = await FirebaseFirestore.instance
    .collection("Parents")
    .doc(widget.trainerId)
    .get();
    
    //String trainerName=parentDocument["name"];
      final parentDoc = parentSnap.docs.first;
      final parentId = parentDoc.id;
      final parentData = parentDoc.data();
      // final parentName =
      //     parentData['name'] != null ? parentData['name'].toString() : '';
          _TrainerDetailScreenState _trainerDetailScreenState=_TrainerDetailScreenState();

      // create appointment document with exact structure you requested
      await _firestore.collection("Appointments").add({
        'userType':"Trainer",
        'trainerName':widget.name,
        'name':selectedPetname,
        "fromParentId": parentId,
        "to":widget.trainerId,
        "petId": selectedPetId,
        "appointmentType": descriptionController.text.trim(),
        "petBreed": petBreedController.text,
        "appType":  descriptionController.text.trim(),
        "date": DateFormat('yyyy-MM-dd').format(selectedDate!),
        "time": selectedTime,
        "timeStamp": Timestamp.now(),
        "isAccepted": null, // ✅ new field
      });

      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Training booked successfully!")),
      );
    } catch (e, st) {
      log("Error booking trainer session: $e\n$st");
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
                "Book Training Session",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: textColor),
              ),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: descriptionController,
              decoration: InputDecoration(
                labelText: "Training Type (e.g. Obedience, Agility)",
                filled: true,
                fillColor: const Color(0xFFFFF1E0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16),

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
                            selectedPetname=pet["name"];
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

            ElevatedButton(
              onPressed: _bookSession,
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15)),
              ),
              child: const Text("Book Session"),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

