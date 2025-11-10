// accommodator_home_screen_view.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:superx/View/accommodatorProfile_view.dart';
import 'package:superx/View/accommodator_Notification_View.dart';
import 'package:superx/View/notificationScreen_View.dart';
import 'package:superx/View/schedule_view.dart';
import 'package:superx/View/searchScreen_View.dart';
import '../Controller/AccommodatorHomeScreen_Controller.dart';
import '../Model/AccommodatorHomeScreen_Model.dart';

class AccommodatorHomeScreenPage extends StatelessWidget {
  const AccommodatorHomeScreenPage({super.key});

  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AccommodatorHomeController(),
      child: Consumer<AccommodatorHomeController>(
        builder: (context, controller, _) {
          return Scaffold(
            extendBody: true,
            backgroundColor: backgroundColor,
            appBar: AppBar(
              title: const Text(
                "Welcome, Accommodator 🏠",
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 22,
                  color: textColor,
                ),
              ),
              backgroundColor: Colors.transparent,
              elevation: 0,
            ),

            body: Stack(
              children: [
                // 🌈 Gradient Background
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFFFFF8F0), Color(0xFFF3F8FF)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),

                // 🔹 Main Content
                SingleChildScrollView(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 🏡 Banner Card
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              primaryColor.withOpacity(0.85),
                              secondaryColor.withOpacity(0.8),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 8,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                "Manage your stays, bookings, and reviews easily.",
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const Icon(Icons.home_work_rounded,
                                size: 60, color: Colors.white),
                          ],
                        ),
                      )
                          .animate()
                          .fadeIn(duration: 500.ms)
                          .slideY(begin: 0.2, end: 0),

                      const SizedBox(height: 25),

                      // 📅 Current Bookings
                      const Text(
                        "Current Bookings",
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                          color: textColor,
                        ),
                      )
                          .animate()
                          .fadeIn(delay: 200.ms, duration: 400.ms)
                          .slideX(begin: -0.2, end: 0),

                      const SizedBox(height: 14),

                      // 🔹 Firestore Stream for Bookings
                      StreamBuilder(
                        stream: FirebaseFirestore.instance
                            .collection("Accommodators")
                            .where("email",
                                isEqualTo:
                                    FirebaseAuth.instance.currentUser!.email!)
                            .limit(1)
                            .snapshots(),
                        builder: (context, accomSnap) {
                          if (!accomSnap.hasData ||
                              accomSnap.data!.docs.isEmpty) {
                            return const Center(
                                child: CircularProgressIndicator());
                          }

                          String accomId = accomSnap.data!.docs.first.id;

                          return StreamBuilder(
                            stream: FirebaseFirestore.instance
                                .collection("Bookings")
                                .where("to", isEqualTo: accomId)
                                .snapshots(),
                            builder: (context, snapshot) {
                              if (!snapshot.hasData) {
                                return const Center(
                                    child: CircularProgressIndicator());
                              }

                              var bookings = snapshot.data!.docs;
                              if (bookings.isEmpty) {
                                return const Padding(
                                  padding: EdgeInsets.only(top: 10),
                                  child: Text(
                                    "No Current Bookings 📭",
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                ).animate().fadeIn();
                              }

                              return Column(
                                children: bookings.map((doc) {
                                  var data =
                                      doc.data() as Map<String, dynamic>;

                                  return Padding(
                                    padding:
                                        const EdgeInsets.only(bottom: 12),
                                    child: _bookingCard(
                                      data['petName'] ?? 'Pet',
                                      data['checkIn'] ?? '--',
                                      data['checkOut'] ?? '--',
                                      data['status'] ?? 'Pending',
                                    ).animate().fadeIn(duration: 300.ms),
                                  );
                                }).toList(),
                              );
                            },
                          );
                        },
                      ),

                      const SizedBox(height: 30),

                      // ⚡ Quick Actions Header
                      const Text(
                        "Quick Actions",
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                          color: textColor,
                        ),
                      )
                          .animate()
                          .fadeIn(delay: 200.ms, duration: 400.ms)
                          .slideX(begin: -0.2, end: 0),

                      const SizedBox(height: 12),

                      // ⚡ Quick Actions Row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _quickActionCard(
                            "My Bookings",
                            Icons.book_online,
                            () {    
                              Navigator.of(context).push(MaterialPageRoute( builder: (context) => SchedulePage()));                          
                            },
                            // GestureDetector( onTap: () {
                            // Navigator.of(context).push(MaterialPageRoute( builder: (context) => SchedulePage())); }, 
                            // child: _quickActionCard( "My Schedule", Icons.calendar_month), ),
                          ),
                          _quickActionCard(
                            "Add Availability",
                            Icons.add_circle_outline,
                            () {},
                          ),
                          _quickActionCard(
                            "My Reviews",
                            Icons.reviews_rounded,
                            () {},
                          ),
                        ],
                      )
                          .animate()
                          .fadeIn(duration: 400.ms)
                          .scale(begin: const Offset(0.9, 0.9), end: Offset(1, 1)),

                      const SizedBox(height: 30),

                      // 💬 Recent Reviews Header
                      const Text(
                        "Recent Reviews",
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                          color: textColor,
                        ),
                      ),
                      const SizedBox(height: 10),

                      StreamBuilder(
                        stream: FirebaseFirestore.instance
                            .collection("Reviews")
                            .where("toType", isEqualTo: "accommodator")
                            .snapshots(),
                        builder: (context, snapshot) {
                          if (!snapshot.hasData) {
                            return const Center(
                                child: CircularProgressIndicator());
                          }

                          var reviews = snapshot.data!.docs;
                          if (reviews.isEmpty) {
                            return const Text(
                              "No Reviews Yet ⭐",
                              style:
                                  TextStyle(color: Colors.grey, fontSize: 14),
                            );
                          }

                          return Column(
                            children: reviews.map((doc) {
                              var data =
                                  doc.data() as Map<String, dynamic>;
                              return _reviewCard(
                                data['reviewerName'] ?? 'User',
                                data['comment'] ?? 'No comment',
                                (data['rating'] ?? 0).toInt(),
                              )
                                  .animate()
                                  .fadeIn(duration: 300.ms)
                                  .slideY(begin: 0.2, end: 0);
                            }).toList(),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // 🧭 Bottom Navigation Bar
            bottomNavigationBar: ClipRRect(
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24)),
              child: BottomNavigationBar(
                type: BottomNavigationBarType.fixed,
                backgroundColor: Colors.white,
                currentIndex: controller.selectedIndex,
                selectedItemColor: primaryColor,
                unselectedItemColor: Colors.grey.shade500,
                elevation: 20,
                showUnselectedLabels: true,
                onTap: controller.onTabChange,
                items: [
                  const BottomNavigationBarItem(
                    icon: Icon(Icons.home_filled),
                    label: 'Home',
                  ),
                  BottomNavigationBarItem(
                    icon: IconButton(
                      icon: const Icon(Icons.search_rounded),
                      onPressed: () {
                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => SearchScreen()));
                      },
                    ),
                    label: 'Search',
                  ),
                  BottomNavigationBarItem(
                    icon: IconButton(
                      icon: const Icon(Icons.notifications_rounded),
                      onPressed: () {
                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => NotificationScreenA()));
                      },
                    ),
                    label: 'Notifications',
                  ),
                  BottomNavigationBarItem(
                    icon: IconButton(
                      icon: const Icon(Icons.person_rounded),
                      onPressed: () {
                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => AccommodatorProfileView()));
                      },
                    ),
                    label: 'Profile',
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // 🔸 Booking Card Widget
  static Widget _bookingCard(
      String petName, String checkIn, String checkOut, String status) {
    Color statusColor;
    switch (status) {
      case "Ongoing":
        statusColor = Colors.green;
        break;
      case "Upcoming":
        statusColor = Colors.orange;
        break;
      case "Completed":
        statusColor = Colors.blueGrey;
        break;
      default:
        statusColor = Colors.grey;
    }

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
              color: Colors.black12.withOpacity(0.08),
              blurRadius: 6,
              offset: const Offset(0, 3))
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                petName,
                style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: textColor),
              ),
              const SizedBox(height: 4),
              Text("Check-in: $checkIn\nCheck-out: $checkOut",
                  style: TextStyle(color: Colors.grey.shade700, fontSize: 13)),
            ],
          ),
          Text(
            status,
            style: TextStyle(
              color: statusColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // 🔸 Quick Action Card
  static Widget _quickActionCard(
      String title, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFFFF0DB), Color(0xFFFFE4C1)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.orange.withOpacity(0.15),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: secondaryColor, size: 30),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔸 Review Card
  static Widget _reviewCard(String name, String comment, int rating) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
              color: Colors.black12.withOpacity(0.08),
              blurRadius: 6,
              offset: const Offset(0, 3))
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.person_rounded, size: 40, color: secondaryColor),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                        color: textColor)),
                const SizedBox(height: 4),
                Row(
                  children: List.generate(
                    5,
                    (index) => Icon(
                      index < rating
                          ? Icons.star_rounded
                          : Icons.star_border_rounded,
                      color: Colors.amber,
                      size: 18,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(comment,
                    style: TextStyle(color: Colors.grey.shade700, fontSize: 13)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
