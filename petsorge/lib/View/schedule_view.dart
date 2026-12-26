import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

//doctor schedule page

class SchedulePage extends StatefulWidget {
  const SchedulePage({super.key});

  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  static const Color primaryColor = Color(0xFFF7B267);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);

  List<Map<String, dynamic>> acceptedAppointments = [];
  String? doctorDocId;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadAcceptedAppointments();
  }

  Future<void> _loadAcceptedAppointments() async {
    await _getDoctorDocId();
    await _fetchAcceptedAppointments();
  }

  Future<void> _getDoctorDocId() async {
    String email = FirebaseAuth.instance.currentUser!.email!;

    final snap = await FirebaseFirestore.instance
        .collection('Doctors')
        .where('email', isEqualTo: email)
        .get();

    if (snap.docs.isNotEmpty) {
      doctorDocId = snap.docs.first.id;
    }
  }

  Future<void> _fetchAcceptedAppointments() async {
    if (doctorDocId == null) {
      setState(() => isLoading = false);
      return;
    }

    try {
      final snap = await FirebaseFirestore.instance
          .collection("Appointments")
          .where("to", isEqualTo: doctorDocId)
          .where("isAccepted", isEqualTo: true)
          .get();

      acceptedAppointments.clear();
      for (var doc in snap.docs) {
        var data = doc.data();
        acceptedAppointments.add({
          "id": doc.id,
          "petBreed": data["petBreed"] ?? "Unknown",
          "date": data["date"] ?? "",
          "time": data["time"] ?? "",
          "appointmentType": data["appointmentType"] ?? "",
          "appType": data["appType"] ?? "",
        });
      }
    } catch (e) {
      print("Error fetching accepted appointments: $e");
    }

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text("Schedule ✅"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : acceptedAppointments.isEmpty
              ? const Center(
                  child: Text("No Accepted Appointments Yet 😕",
                      style: TextStyle(color: Colors.grey)))
              : ListView.builder(
                  padding: const EdgeInsets.all(18),
                  itemCount: acceptedAppointments.length,
                  itemBuilder: (context, index) {
                    final item = acceptedAppointments[index];
                    return _scheduleCard(item);
                  },
                ),
    );
  }

  Widget _scheduleCard(Map<String, dynamic> data) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.shade100.withOpacity(0.3),
            blurRadius: 10,
          )
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: primaryColor.withOpacity(0.3),
            child:
                const Icon(Icons.pets, color: primaryColor, size: 26),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Pet Breed: ${data['petBreed']}",
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: textColor)),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.calendar_today, size: 14, color: textColor),
                    const SizedBox(width: 6),
                    Text(data["date"],
                        style: const TextStyle(fontSize: 13, color: textColor)),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.access_time, size: 14, color: textColor),
                    const SizedBox(width: 6),
                    Text(data["time"],
                        style: const TextStyle(fontSize: 13, color: textColor)),
                  ],
                ),
                const SizedBox(height: 6),
                Text("Type: ${data["appointmentType"]}",
                    style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade700,
                        fontWeight: FontWeight.w500)),
              ],
            ),
          )
        ],
      ),
    );
  }
}
