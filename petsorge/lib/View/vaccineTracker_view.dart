import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:superx/View/vaccineListpage.dart';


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

  // 🔹 Get logged in parent's document ID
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

    // ✅ Add to pet's vaccination list
    final ref = await _firestore
        .collection('pets')
        .doc(widget.petId)
        .collection('vaccinations')
        .add({
      'name': selectedVaccineName,
      'dueDate': selectedDate,
      'completed': false,
      'createdAt': DateTime.now(),
    });

    // ✅ Also create reminder in "Reminders/UserReminders"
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

      // Reminder for one day before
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

  // 🔹 Select Vaccine Name
  Future<void> _selectVaccine(BuildContext context) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const VaccineListPage()),
    );

    if (result != null) {
      setState(() => selectedVaccineName = result);
    }
  }

  // 🔹 Mark Vaccine as Done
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
      appBar: AppBar(
        title: const Text("Vaccination Tracker 🐾"),
        backgroundColor: Colors.teal,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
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
                      onPressed: () => _pickDate(context),
                      child: const Text("Pick Date"),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ElevatedButton.icon(
                  onPressed: _saveVaccine,
                  icon: const Icon(Icons.save),
                  label: const Text("Add Vaccination"),
                ),
              ],
            ),
          ),

          const Divider(thickness: 2),

          // 🔹 Vaccination List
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
                      child: Text("No vaccinations yet."));
                }

                final docs = snapshot.data!.docs;
                return ListView.builder(
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final data = docs[index].data() as Map<String, dynamic>;
                    final dueDate = (data['dueDate'] as Timestamp).toDate();
                    final completed = data['completed'] ?? false;

                    return Card(
                      margin: const EdgeInsets.all(8),
                      child: ListTile(
                        title: Text(
                          data['name'],
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            decoration:
                                completed ? TextDecoration.lineThrough : null,
                          ),
                        ),
                        subtitle: Text(
                            "Due: ${DateFormat('dd MMM yyyy').format(dueDate)}"),
                        trailing: completed
                            ? const Icon(Icons.check_circle, color: Colors.green)
                            : ElevatedButton(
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
}