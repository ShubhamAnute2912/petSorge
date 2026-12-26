import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class NotificationScreenA extends StatefulWidget {
  const NotificationScreenA({super.key});

  @override
  State<NotificationScreenA> createState() => _NotificationScreenAState();
}

class _NotificationScreenAState extends State<NotificationScreenA> {
  static const Color primaryColor = Color(0xFFF7B267);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);

  List<Map<String, dynamic>> notifications = [];
  bool isLoading = true;
  String? accommodatorDocId;

  @override
  void initState() {
    super.initState();
    _loadNotifications();
  }

  Future<void> _loadNotifications() async {
    await _getAccommodatorDocId();
    await _fetchNotifications();
    setState(() => isLoading = false);
  }

  /// ✅ Get logged-in Accommodator document ID
  Future<void> _getAccommodatorDocId() async {
    try {
      String email = FirebaseAuth.instance.currentUser!.email!;
      final snap = await FirebaseFirestore.instance
          .collection('Accommodators')
          .where('email', isEqualTo: email)
          .get();

      if (snap.docs.isNotEmpty) {
        accommodatorDocId = snap.docs.first.id;
        log("Accommodator ID: $accommodatorDocId");
      } else {
        log("No Accommodator found for this email");
      }
    } catch (e) {
      log("Error getting Accommodator ID: $e");
    }
  }

  /// ✅ Fetch notifications (appointments sent *to* this accommodator)
  Future<void> _fetchNotifications() async {
    if (accommodatorDocId == null) return;

    try {
      final snap = await FirebaseFirestore.instance
          .collection("Appointments")
          .where("to", isEqualTo: accommodatorDocId)
          .get();

      notifications.clear();
      for (var doc in snap.docs) {
        var data = doc.data();
        notifications.add({
          "id": doc.id,
          "title": "New Booking Request",
          "petName": data['name'] ?? "Unknown Pet",
          "petType": data['petType'] ?? "Unknown Type",
          "date": data['date'] ?? "",
          "time": data['time'] ?? "",
          "isAccepted": data['isAccepted'],
        });
      }
      setState(() {});
    } catch (e) {
      log("Error fetching notifications: $e");
    }
  }

  /// ✅ Update acceptance/rejection status
  Future<void> _updateStatus(String docId, int index, bool accepted) async {
    await FirebaseFirestore.instance
        .collection("Appointments")
        .doc(docId)
        .update({"isAccepted": accepted});

    setState(() {
      notifications[index]["isAccepted"] = accepted;
    });
  }

  /// ✅ Delete single notification
  Future<void> _deleteSingle(String docId, int index) async {
    await FirebaseFirestore.instance
        .collection("Appointments")
        .doc(docId)
        .delete();

    setState(() {
      notifications.removeAt(index);
    });
  }

  void _showDeleteDialog(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete Notification?"),
        content: const Text("Do you want to delete this notification?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _deleteSingle(notifications[index]["id"], index);
            },
            child: const Text("Delete"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text(
          "Notifications 🔔",
          style: TextStyle(
              fontWeight: FontWeight.bold, fontSize: 20, color: textColor),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : notifications.isEmpty
              ? const Center(
                  child: Text(
                    "No notifications yet 💤",
                    style: TextStyle(color: Colors.grey),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: notifications.length,
                  itemBuilder: (context, index) {
                    final item = notifications[index];
                    return GestureDetector(
                      onLongPress: () => _showDeleteDialog(index),
                      child: Dismissible(
                        key: Key(item["id"]),
                        background: Container(
                          padding: const EdgeInsets.only(left: 20),
                          alignment: Alignment.centerLeft,
                          decoration: BoxDecoration(
                            color: Colors.green.withOpacity(0.8),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child:
                              const Icon(Icons.check, color: Colors.white),
                        ),
                        secondaryBackground: Container(
                          padding: const EdgeInsets.only(right: 20),
                          alignment: Alignment.centerRight,
                          decoration: BoxDecoration(
                            color: Colors.red.withOpacity(0.8),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child:
                              const Icon(Icons.close, color: Colors.white),
                        ),
                        confirmDismiss: (direction) async {
                          if (direction == DismissDirection.startToEnd) {
                            _updateStatus(item["id"], index, true);
                          } else {
                            _updateStatus(item["id"], index, false);
                          }
                          return false;
                        },
                        child: _notificationCard(item),
                      ),
                    );
                  },
                ),
    );
  }

  /// ✅ Notification Card
  Widget _notificationCard(Map<String, dynamic> data) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.green.shade100.withOpacity(0.3),
            blurRadius: 10,
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: primaryColor.withOpacity(0.3),
                radius: 28,
                child:
                    const Icon(Icons.pets, color: primaryColor, size: 26),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(data["title"] ?? "Notification",
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: textColor)),
                    const SizedBox(height: 6),
                    Text("Pet: ${data['petName']}",
                        style: const TextStyle(
                            fontSize: 13, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text("${data['date']} | ${data['time']}",
                        style: TextStyle(
                            color: Colors.grey.shade600, fontSize: 12)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (data["isAccepted"] == null)
            const Align(
              alignment: Alignment.centerRight,
              child: Text(
                "⏳ Pending",
                style: TextStyle(
                    color: Colors.orange,
                    fontWeight: FontWeight.bold,
                    fontSize: 14),
              ),
            )
          else if (data["isAccepted"] == true)
            const Align(
              alignment: Alignment.centerRight,
              child: Text(
                "✅ Accepted",
                style: TextStyle(
                    color: Colors.green, fontWeight: FontWeight.bold),
              ),
            )
          else
            const Align(
              alignment: Alignment.centerRight,
              child: Text(
                "❌ Rejected",
                style: TextStyle(
                    color: Colors.red, fontWeight: FontWeight.bold),
              ),
            ),
        ],
      ),
    );
  }
}
