class Appointment {
  final String petName;
  final String reason;
  final String time;

  Appointment({
    required this.petName,
    required this.reason,
    required this.time,
  });

  factory Appointment.fromMap(Map<String, dynamic> map) {
    return Appointment(
      petName: map['petName'],
      reason: map['reason'],
      time: map['time'],
    );
  }
}
