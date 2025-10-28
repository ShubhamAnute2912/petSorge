import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FetchAppointmentController {
  final FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
  FirebaseAuth firebaseAuth=FirebaseAuth.instance;
 

  /// Holds all fetched appointment documents
  List<Map<String, dynamic>> appointments = [];

  /// 🔹 Fetch all appointments
  Future<void> getAllAppointments() async {
    try {
      final snapshot = await firebaseFirestore.collection("Appointments").get();

      appointments = snapshot.docs.map((doc) {
        final data = doc.data();
        return {
          'id': doc.id,
          'petBreed': data['petBreed'] ?? 'Unknown Pet',
          'priority': data['priority'] ?? 'Normal',
          'date': data['date'] ?? '',
          'time': data['time'] ?? '',
          'from': data['from'] ?? '',
          'to': data['to'] ?? '',
          'isAccepted': data['isAccepted'] ?? false,
        };
      }).toList();

      log("Fetched ${appointments.length} appointments successfully.");
    } catch (e) {
      log("Error fetching appointments: $e");
    }
  }

  /// 🔹 Fetch a specific appointment by document ID
  Future<Map<String, dynamic>?> getAppointmentById() async {
    try {
       String? email=await firebaseAuth.currentUser!.email;

      final data=await firebaseFirestore.collection("Doctors").where("email",isEqualTo: email).get();
      var docsss = data.docs.first;
      String docId=docsss.id;













      final doc =
          await firebaseFirestore.collection("Appointments").doc(docId).get();

      if (!doc.exists) {
        log("No appointment found for docId: $docId");
        return null;
      }

      final dataappointment = doc.data()!;
      final appointment = {
        'id': doc.id,
        'appointmentType': dataappointment['appointmentType'],
        'timeSlotBooked':dataappointment['time'],
        'priority': dataappointment['priority'] ?? 'Normal',
        'date': dataappointment['date'] ?? '',
        'time': dataappointment['timeStamp'] ?? '',
        'from': dataappointment['from'] ?? '',
        'to': dataappointment['to'] ?? '',
        'isAccepted': dataappointment['isAccepted'] ?? false,
      };

      log("Fetched appointment for docId: $docId");
      log("${appointment["id"]}");
      return appointment;
      log("${appointment["id"]}");
    } catch (e) {
      log("Error fetching appointment by ID: $e");
      return null;
    }
  }
}
