// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';

// class ParentNotificationScreen extends StatefulWidget {
//   const ParentNotificationScreen({super.key});

//   @override
//   State<ParentNotificationScreen> createState() =>
//       _ParentNotificationScreenState();
// }

// class _ParentNotificationScreenState extends State<ParentNotificationScreen> {
//   static const Color primaryColor = Color(0xFFF7B267);
//   static const Color backgroundColor = Color(0xFFFFF8F0);
//   static const Color textColor = Color(0xFF3A3A3A);

//   String? parentDocId;
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _getParentDocId();
//   }

//   Future<void> _getParentDocId() async {
//     String email = FirebaseAuth.instance.currentUser!.email!;

//     final snap = await FirebaseFirestore.instance
//         .collection('Parents')
//         .where('email', isEqualTo: email)
//         .get();

//     if (snap.docs.isNotEmpty) {
//       parentDocId = snap.docs.first.id;
//     }

//     setState(() => isLoading = false);
//   }

//   Future<void> _deleteNotification(String docId) async {
//     await FirebaseFirestore.instance
//         .collection("Appointments")
//         .doc(docId)
//         .delete();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: backgroundColor,
//       appBar: AppBar(
//         title: const Text("My Notifications 🔔",
//             style: TextStyle(
//                 fontWeight: FontWeight.bold, fontSize: 20, color: textColor)),
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//       ),

//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : parentDocId == null
//               ? const Center(
//                   child: Text("No Account Found ❌",
//                       style: TextStyle(color: Colors.red)))
//               : StreamBuilder(
//                   stream: FirebaseFirestore.instance
//                       .collection("Appointments")
//                       .where("fromParentId", isEqualTo: parentDocId)
//                       .snapshots(),
//                   builder: (context, snapshot) {
//                     if (!snapshot.hasData) {
//                       return const Center(
//                           child: CircularProgressIndicator());
//                     }

//                     var docs = snapshot.data!.docs;
//                     if (docs.isEmpty) {
//                       return const Center(
//                         child: Text("No Notifications Yet 💤",
//                             style: TextStyle(color: Colors.grey)),
//                       );
//                     }

//                     return ListView.builder(
//                       padding: const EdgeInsets.all(16),
//                       itemCount: docs.length,
//                       itemBuilder: (context, index) {
//                         var data =
//                             docs[index].data() as Map<String, dynamic>;
//                         String id = docs[index].id;

//                         return GestureDetector(
//                           onLongPress: () => _showDeleteDialog(id),
//                           child: _notificationCard(data),
//                         );
//                       },
//                     );
//                   }),
//     );
//   }

//   void _showDeleteDialog(String docId) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text("Delete Notification?"),
//         content: const Text("Are you sure you want to delete this?"),
//         actions: [
//           TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text("Cancel")),
//           ElevatedButton(
//               onPressed: () {
//                 Navigator.pop(context);
//                 _deleteNotification(docId);
//               },
//               child: const Text("Delete")),
//         ],
//       ),
//     );
//   }

//   Widget _notificationCard(Map<String, dynamic> data) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 18),
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(18),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.orange.shade100.withOpacity(0.3),
//             blurRadius: 10,
//           )
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               CircleAvatar(
//                 backgroundColor: primaryColor.withOpacity(0.3),
//                 radius: 28,
//                 child: const Icon(Icons.pets,
//                     color: primaryColor, size: 26),
//               ),
//               const SizedBox(width: 14),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text("Your Appointment",
//                         style: const TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 16,
//                             color: textColor)),
//                     const SizedBox(height: 6),
//                      Text("Pet name: ${data['name']}"),
//                     const SizedBox(height: 4),
//                     Text("${data['userType']} :""${data['trainerName']}"),
//                     const SizedBox(height: 4),
                    
//                     Text("Pet Breed: ${data['petBreed']}"),
//                     const SizedBox(height: 4),
//                     Text("${data['date']} | ${data['time']}",
//                         style: TextStyle(
//                             color: Colors.grey.shade600, fontSize: 12)),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 14),

//           /// ✅ Live Status
//           if (data["isAccepted"] == null)
//             const Text("⏳ Pending",
//                 style: TextStyle(
//                     color: Colors.orange,
//                     fontWeight: FontWeight.bold,
//                     fontSize: 14))
//           else if (data["isAccepted"] == true)
//             const Text("✅ Accepted",
//                 style: TextStyle(
//                     color: Colors.green,
//                     fontWeight: FontWeight.bold))
//           else
//             const Text("❌ Rejected",
//                 style: TextStyle(
//                     color: Colors.red,
//                     fontWeight: FontWeight.bold)),
//         ],
//       ),
//     );
//   }
// }
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class ParentNotificationScreen extends StatefulWidget {
  const ParentNotificationScreen({super.key});

  @override
  State<ParentNotificationScreen> createState() =>
      _ParentNotificationScreenState();
}

class _ParentNotificationScreenState extends State<ParentNotificationScreen> {
  static const Color primaryColor = Color(0xFFF7B267);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);

  String? parentDocId;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _getParentDocId();
  }

  Future<void> _getParentDocId() async {
    String email = FirebaseAuth.instance.currentUser!.email!;

    final snap = await FirebaseFirestore.instance
        .collection('Parents')
        .where('email', isEqualTo: email)
        .get();

    if (snap.docs.isNotEmpty) {
      parentDocId = snap.docs.first.id;
    }

    setState(() => isLoading = false);
  }

  Future<void> _deleteNotification(String docId) async {
    await FirebaseFirestore.instance
        .collection("Appointments")
        .doc(docId)
        .delete();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text("My Notifications 🔔",
            style: TextStyle(
                fontWeight: FontWeight.bold, fontSize: 20, color: textColor)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),

      // ✅ Combined Appointments + Reminders
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : parentDocId == null
              ? const Center(
                  child: Text("No Account Found ❌",
                      style: TextStyle(color: Colors.red)))
              : StreamBuilder(
                  stream: FirebaseFirestore.instance
                      .collection("Appointments")
                      .where("fromParentId", isEqualTo: parentDocId)
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    var appointmentDocs = snapshot.data!.docs;

                    // ✅ Nested Stream for Reminders
                    return StreamBuilder(
                      stream: FirebaseFirestore.instance
                          .collection("Reminders")
                          .doc(parentDocId)
                          .collection("UserReminders")
                          .orderBy("createdAt", descending: true)
                          .snapshots(),
                      builder: (context, reminderSnap) {
                        if (!reminderSnap.hasData) {
                          return const Center(
                              child: CircularProgressIndicator());
                        }

                        var reminderDocs = reminderSnap.data!.docs;

                        // Combine both Appointments + Reminders
                        var allNotifications = [
                          ...appointmentDocs.map((d) => {
                                "type": "appointment",
                                "id": d.id,
                                "data": d.data()
                              }),
                          ...reminderDocs.map((d) => {
                                "type": "reminder",
                                "id": d.id,
                                "data": d.data()
                              }),
                        ];

                        if (allNotifications.isEmpty) {
                          return const Center(
                            child: Text("No Notifications Yet 💤",
                                style: TextStyle(color: Colors.grey)),
                          );
                        }

                     return ListView.builder(
  padding: const EdgeInsets.all(16),
  itemCount: allNotifications.length,
  itemBuilder: (context, index) {
    var item = allNotifications[index];
    var data = item["data"] as Map<String, dynamic>;
    String? id = item["id"] as String?; // ✅ Explicit cast fixes type issue

    if (item["type"] == "appointment") {
      return GestureDetector(
        onLongPress: () {
          if (id != null) _showDeleteDialog(id); // ✅ Safe check before delete
        },
        child: _notificationCard(data),
      );
    } else {
      return _reminderCard(data);
    }
  },
);

                      },
                    );
                  }),
    );
  }

  void _showDeleteDialog(String docId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete Notification?"),
        content: const Text("Are you sure you want to delete this?"),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel")),
          ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _deleteNotification(docId);
              },
              child: const Text("Delete")),
        ],
      ),
    );
  }

  Widget _notificationCard(Map<String, dynamic> data) {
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
                    const Text("Your Appointment",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: textColor)),
                    const SizedBox(height: 6),
                    Text("Pet name: ${data['name']}"),
                    const SizedBox(height: 4),
                    Text("${data['userType']} : ${data['trainerName']}"),
                    const SizedBox(height: 4),
                    Text("Pet Breed: ${data['petBreed']}"),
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

          /// ✅ Live Status
          if (data["isAccepted"] == null)
            const Text("⏳ Pending",
                style: TextStyle(
                    color: Colors.orange,
                    fontWeight: FontWeight.bold,
                    fontSize: 14))
          else if (data["isAccepted"] == true)
            const Text("✅ Accepted",
                style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold))
          else
            const Text("❌ Rejected",
                style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  // ✅ New Reminder Card (Vaccines, Medicines, etc.)
  Widget _reminderCard(Map<String, dynamic> data) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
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
          const Icon(Icons.alarm, color: Colors.orange, size: 28),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(data['title'] ?? "Reminder",
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 6),
                Text(data['message'] ?? ""),
                const SizedBox(height: 6),
                Text("${data['date']} | ${data['time']}",
                    style: TextStyle(
                        color: Colors.grey.shade600, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}