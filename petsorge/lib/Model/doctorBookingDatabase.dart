import 'package:cloud_firestore/cloud_firestore.dart';

class Doctorbookingdatabase {
  final String from;
  final String to;
  final String date;
  final String time;
  final String priority;
  final String petBreed;
  final Timestamp? timeStamp;

  Doctorbookingdatabase({
    required this.from,
    required this.date,
    required this.timeStamp,
    required this.petBreed,
    required this.priority,
    required this.time,
    required this.to
  });

}