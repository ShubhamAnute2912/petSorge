import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:superx/View/vaccineListpage.dart';

<<<<<<< HEAD
=======
// 🎨 App Color Theme
class AppColors {
  static const Color primaryColor = Color(0xFFF7B267); // Warm Orange
  static const Color secondaryColor = Color(0xFFDAB49D); // Muted Pink/Beige
  static const Color backgroundColor = Color(0xFFFFF8F0); // Very Light Cream
  static const Color backBottomColor = Color(0xFFFFEBD2); // Lighter Cream
  static const Color lightServiceColor = Color(0xFFFFF1E0); // Lightest Cream
}
>>>>>>> 3b80193465eb74ae7a4d5e03e16e4fc770ecbf5a

class VaccinationTracker extends StatefulWidget {
  final String petId;
  const VaccinationTracker({super.key, required this.petId});

  @override
  State<VaccinationTracker> createState() => _VaccinationTrackerState();
}

class _VaccinationTrackerState extends State<VaccinationTracker> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  String? selectedVaccineName;
  DateTime? selectedDate;
  String? parentDocId;

  @override
  void initState() {
    super.initState();
    _getParentDocId();
  }

<<<<<<< HEAD
  // 🔹 Get logged in parent's document ID
=======
  // 🔹 Get Parent Doc ID
>>>>>>> 3b80193465eb74ae7a4d5e03e16e4fc770ecbf5a
  Future<void> _getParentDocId() async {
    String email = FirebaseAuth.instance.currentUser!.email!;
    final snap = await _firestore
        .collection('Parents')
        .where('email', isEqualTo: email)
        .get();

    if (snap.docs.isNotEmpty) {
      parentDocId = snap.docs.first.id;
    }
  }

  // 🔹 Pick Date
  Future<void> _pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) setState(() => selectedDate = picked);
  }

  // 🔹 Save Vaccine + Reminder
  Future<void> _saveVaccine() async {
    if (selectedVaccineName == null || selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Select vaccine and date first")),
      );
      return;
    }

<<<<<<< HEAD
    // ✅ Add to pet's vaccination list
    final ref = await _firestore
=======
    await _firestore
>>>>>>> 3b80193465eb74ae7a4d5e03e16e4fc770ecbf5a
        .collection('pets')
        .doc(widget.petId)
        .collection('vaccinations')
        .add({
      'name': selectedVaccineName,
      'dueDate': selectedDate,
      'completed': false,
      'createdAt': DateTime.now(),
    });

<<<<<<< HEAD
    // ✅ Also create reminder in "Reminders/UserReminders"
=======
>>>>>>> 3b80193465eb74ae7a4d5e03e16e4fc770ecbf5a
    if (parentDocId != null) {
      final formattedDate = DateFormat('dd MMM yyyy').format(selectedDate!);
      final formattedTime = DateFormat('hh:mm a').format(selectedDate!);

      // Reminder for vaccine day
      await _firestore
          .collection('Reminders')
          .doc(parentDocId)
          .collection('UserReminders')
          .add({
        'title': "Vaccine Due Today 💉",
        'message': "It's time for $selectedVaccineName vaccination!",
        'date': formattedDate,
        'time': formattedTime,
        'createdAt': DateTime.now(),
      });

<<<<<<< HEAD
      // Reminder for one day before
=======
      // Reminder one day before
>>>>>>> 3b80193465eb74ae7a4d5e03e16e4fc770ecbf5a
      final oneDayBefore = selectedDate!.subtract(const Duration(days: 1));
      await _firestore
          .collection('Reminders')
          .doc(parentDocId)
          .collection('UserReminders')
          .add({
        'title': "Upcoming Vaccine Reminder 🐶",
        'message': "Tomorrow is $selectedVaccineName vaccination day!",
        'date': DateFormat('dd MMM yyyy').format(oneDayBefore),
        'time': DateFormat('hh:mm a').format(oneDayBefore),
        'createdAt': DateTime.now(),
      });
    }

    setState(() {
      selectedVaccineName = null;
      selectedDate = null;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Vaccination added ✅ Reminder created")),
    );
  }

<<<<<<< HEAD
  // 🔹 Select Vaccine Name
=======
  // 🔹 Select Vaccine
>>>>>>> 3b80193465eb74ae7a4d5e03e16e4fc770ecbf5a
  Future<void> _selectVaccine(BuildContext context) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const VaccineListPage()),
    );
<<<<<<< HEAD

    if (result != null) {
      setState(() => selectedVaccineName = result);
    }
  }

  // 🔹 Mark Vaccine as Done
=======
    if (result != null) setState(() => selectedVaccineName = result);
  }

  // 🔹 Mark as Done
>>>>>>> 3b80193465eb74ae7a4d5e03e16e4fc770ecbf5a
  Future<void> _markAsDone(String docId) async {
    await _firestore
        .collection('pets')
        .doc(widget.petId)
        .collection('vaccinations')
        .doc(docId)
        .update({'completed': true});
  }

  // 🔹 UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
<<<<<<< HEAD
      appBar: AppBar(
        title: const Text("Vaccination Tracker 🐾"),
        backgroundColor: Colors.teal,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
=======
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        title: const Text(
          "Vaccination Tracker 🐾",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        elevation: 4,
      ),
      body: Column(
        children: [
          // --- Add Vaccine Section ---
          Container(
            decoration: BoxDecoration(
              color: AppColors.lightServiceColor,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(18),
                bottomRight: Radius.circular(18),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            padding: const EdgeInsets.all(16),
>>>>>>> 3b80193465eb74ae7a4d5e03e16e4fc770ecbf5a
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        selectedVaccineName ?? "No vaccine selected",
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                    ElevatedButton(
<<<<<<< HEAD
=======
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
>>>>>>> 3b80193465eb74ae7a4d5e03e16e4fc770ecbf5a
                      onPressed: () => _selectVaccine(context),
                      child: const Text("Select Vaccine"),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        selectedDate == null
                            ? "No date selected"
                            : "Date: ${DateFormat('dd MMM yyyy').format(selectedDate!)}",
                      ),
                    ),
                    ElevatedButton(
<<<<<<< HEAD
=======
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.secondaryColor,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
>>>>>>> 3b80193465eb74ae7a4d5e03e16e4fc770ecbf5a
                      onPressed: () => _pickDate(context),
                      child: const Text("Pick Date"),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ElevatedButton.icon(
<<<<<<< HEAD
=======
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
>>>>>>> 3b80193465eb74ae7a4d5e03e16e4fc770ecbf5a
                  onPressed: _saveVaccine,
                  icon: const Icon(Icons.save),
                  label: const Text("Add Vaccination"),
                ),
              ],
            ),
          ),

<<<<<<< HEAD
          const Divider(thickness: 2),

          // 🔹 Vaccination List
=======
          const SizedBox(height: 10),
          const Text(
            "Vaccination List",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor,
            ),
          ),

          const SizedBox(height: 6),

          // --- Vaccination List ---
>>>>>>> 3b80193465eb74ae7a4d5e03e16e4fc770ecbf5a
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: _firestore
                  .collection('pets')
                  .doc(widget.petId)
                  .collection('vaccinations')
                  .orderBy('dueDate')
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.data!.docs.isEmpty) {
                  return const Center(
<<<<<<< HEAD
                      child: Text("No vaccinations yet."));
=======
                      child: Text("No vaccinations yet.",
                          style: TextStyle(color: Colors.grey)));
>>>>>>> 3b80193465eb74ae7a4d5e03e16e4fc770ecbf5a
                }

                final docs = snapshot.data!.docs;
                return ListView.builder(
<<<<<<< HEAD
=======
                  padding: const EdgeInsets.symmetric(horizontal: 10),
>>>>>>> 3b80193465eb74ae7a4d5e03e16e4fc770ecbf5a
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final data = docs[index].data() as Map<String, dynamic>;
                    final dueDate = (data['dueDate'] as Timestamp).toDate();
                    final completed = data['completed'] ?? false;

                    return Card(
<<<<<<< HEAD
                      margin: const EdgeInsets.all(8),
=======
                      color: AppColors.lightServiceColor,
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15)),
                      margin: const EdgeInsets.symmetric(vertical: 6),
>>>>>>> 3b80193465eb74ae7a4d5e03e16e4fc770ecbf5a
                      child: ListTile(
                        title: Text(
                          data['name'],
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
<<<<<<< HEAD
                            decoration:
                                completed ? TextDecoration.lineThrough : null,
                          ),
                        ),
                        subtitle: Text(
                            "Due: ${DateFormat('dd MMM yyyy').format(dueDate)}"),
                        trailing: completed
                            ? const Icon(Icons.check_circle, color: Colors.green)
                            : ElevatedButton(
=======
                            color: completed
                                ? Colors.grey
                                : AppColors.primaryColor,
                            decoration: completed
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                        subtitle: Text(
                          "Due: ${DateFormat('dd MMM yyyy').format(dueDate)}",
                          style: const TextStyle(color: Colors.black54),
                        ),
                        trailing: completed
                            ? const Icon(Icons.check_circle,
                                color: Colors.green)
                            : ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primaryColor,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12)),
                                ),
>>>>>>> 3b80193465eb74ae7a4d5e03e16e4fc770ecbf5a
                                onPressed: () =>
                                    _markAsDone(docs[index].id),
                                child: const Text("Mark Done"),
                              ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
<<<<<<< HEAD
}
=======
}
>>>>>>> 3b80193465eb74ae7a4d5e03e16e4fc770ecbf5a
