import 'package:flutter/material.dart';

class NotificationScreen extends StatefulWidget {
  final String userType; // 'parent', 'doctor', or 'trainer'

  const NotificationScreen({super.key, required this.userType});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // Colors (matching your app’s theme)
  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);

  late List<Map<String, dynamic>> notifications;

  @override
  void initState() {
    super.initState();
    notifications = _loadNotifications(widget.userType);
  }

  // Load notifications based on user type
  List<Map<String, dynamic>> _loadNotifications(String userType) {
    switch (userType) {
      case 'doctor':
        return [
          _appointmentNotification("John's Labrador", "10 Oct, 3:00 PM"),
          _connectionNotification("New trainer connected with you."),
        ];
      case 'accommodator':
        return [
          _appointmentNotification("John's Labrador", "10 Oct, 3:00 PM"),
          _connectionNotification("New trainer connected with you."),
        ];
      case 'trainer':
        return [
          _appointmentNotification("Training Session - Bella", "8 Oct, 5:30 PM"),
          _connectionNotification("Pet parent 'Rahul' sent a request."),
        ];
      case 'parent':
      default:
        return [
          _connectionNotification("You are now connected to Dr. Arya Patel."),
          _appointmentNotification("Upcoming vet visit", "7 Oct, 4:00 PM"),
          _reminderNotification("Bella’s vaccination due on 9 Oct"),
        ];
    }
  }

  // --- Notification methods returning cards ---

  Map<String, dynamic> _connectionNotification(String message) {
    return {
      'type': 'Connection',
      'icon': Icons.people_alt_rounded,
      'color': Colors.teal,
      'message': message,
      'time': 'Just now',
    };
  }

  Map<String, dynamic> _appointmentNotification(String title, String schedule) {
    return {
      'type': 'Appointment',
      'icon': Icons.event_available_rounded,
      'color': Colors.orange,
      'message': '$title scheduled on $schedule',
      'time': '5 mins ago',
    };
  }

  Map<String, dynamic> _reminderNotification(String message) {
    return {
      'type': 'Reminder',
      'icon': Icons.alarm_rounded,
      'color': Colors.pinkAccent,
      'message': message,
      'time': '1 hr ago',
    };
  }

  // --- UI Builder ---
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Text(
          "Notifications 🔔",
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 20,
            color: textColor,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: notifications.isEmpty
          ? const Center(
              child: Text(
                "No notifications yet 💤",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                final item = notifications[index];
                return _notificationCard(item);
              },
            ),
    );
  }

  Widget _notificationCard(Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.brown.shade100.withOpacity(0.3),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: item['color'].withOpacity(0.2),
            radius: 24,
            child: Icon(
              item['icon'],
              color: item['color'],
              size: 26,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['type'],
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item['message'],
                  style: TextStyle(
                    color: Colors.grey.shade800,
                    fontSize: 13.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item['time'],
                  style: TextStyle(
                    color: Colors.grey.shade500,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
