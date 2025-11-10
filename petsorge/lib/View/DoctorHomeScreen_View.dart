import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:superx/View/PetParentProfilePage_View.dart';
import 'package:superx/View/doctorDetailScreen_View.dart';
import 'package:superx/View/doctorProfile_view.dart';
import 'package:superx/View/schedule_view.dart';
import 'package:superx/View/searchScreen_View.dart';
import '../Controller/DoctorHomeScreen_Controller.dart';
import 'package:superx/View/notificationScreen_View.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DoctorHomeScreen extends StatelessWidget {
  DoctorHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => DoctorHomeController(),
      child: Consumer<DoctorHomeController>(
        builder: (context, controller, _) {
          return Scaffold(
            extendBody: true,
            backgroundColor: const Color(0xFFF9FAFB),
            appBar: AppBar(
              title: const Text(
                "Welcome, Doctor 👋",
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 22,
                  color: Colors.black87,
                ),
              ),
              backgroundColor: Colors.transparent,
              elevation: 0,
            ),

            body: Stack(
              children: [
                // 🌈 Gradient background
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFFFBF6EE), Color(0xFFF3F8FF)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),

                // 🔹 Main content
                SingleChildScrollView(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 🩺 Banner Card
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              DoctorHomeController.primaryColor.withOpacity(0.8),
                              DoctorHomeController.secondaryColor.withOpacity(0.7)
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
                                "Manage your appointments efficiently and stay organized.",
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const Icon(
                              Icons.local_hospital_rounded,
                              size: 60,
                              color: Colors.white,
                            ),
                          ],
                        ),
                      )
                          .animate()
                          .fadeIn(duration: 500.ms)
                          .slideY(begin: 0.2, end: 0),

                      const SizedBox(height: 25),

                      // 📅 Today's Appointments Header
                      const Text(
                        "Today's Appointments",
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                      )
                          .animate()
                          .fadeIn(delay: 200.ms, duration: 400.ms)
                          .slideX(begin: -0.2, end: 0),

                      const SizedBox(height: 14),

                      // ✅ StreamBuilder
                      StreamBuilder(
                        stream: FirebaseFirestore.instance
                            .collection("Doctors")
                            .where("email",
                                isEqualTo:
                                    FirebaseAuth.instance.currentUser!.email!)
                            .limit(1)
                            .snapshots(),
                        builder: (context, doctorSnap) {
                          if (!doctorSnap.hasData ||
                              doctorSnap.data!.docs.isEmpty) {
                            return const Center(
                                child: CircularProgressIndicator());
                          }

                          String doctorId = doctorSnap.data!.docs.first.id;

                          String todayDate =
                              "${DateTime.now().year}-${DateTime.now().month.toString().padLeft(2, '0')}-${DateTime.now().day.toString().padLeft(2, '0')}";

                          return StreamBuilder(
                            stream: FirebaseFirestore.instance
                                .collection('Appointments')
                                .where('to', isEqualTo: doctorId)
                                .where('isAccepted', isEqualTo: true)
                                .where('date', isEqualTo: todayDate)
                                .snapshots(),
                            builder: (context, snapshot) {
                              if (!snapshot.hasData) {
                                return const Center(
                                    child: CircularProgressIndicator());
                              }

                              var list = snapshot.data!.docs;
                              if (list.isEmpty) {
                                return const Padding(
                                  padding: EdgeInsets.only(top: 10),
                                  child: Text(
                                    "No Appointments Today ✅",
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                ).animate().fadeIn();
                              }

                              return Column(
                                children: list.map((doc) {
                                  var data =
                                      doc.data() as Map<String, dynamic>;

                                  return Padding(
                                    padding:
                                        const EdgeInsets.only(bottom: 12),
                                    child: _appointmentCard(
                                      data['petBreed'] ?? "Pet",
                                      data['appointmentType'] ?? "Reason",
                                      data['time'] ?? "--",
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
                          color: Colors.black87,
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
                          GestureDetector( onTap: () {
                            Navigator.of(context).push(MaterialPageRoute( builder: (context) => SchedulePage())); }, 
                            child: _quickActionCard( "My Schedule", Icons.calendar_month), ),
                          _quickActionCard(
                              "Availability", Icons.access_time_filled),
                          _quickActionCard("Chat", Icons.chat_bubble_outline),
                        ],
                      )
                          .animate()
                          .fadeIn(duration: 400.ms)
                          .scale(begin: const Offset(0.9, 0.9), end: Offset(1, 1)),
                    ],
                  ),
                ),
              ],
            ),

            // 🧭 Bottom Navigation Bar
            bottomNavigationBar: ClipRRect(
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24), topRight: Radius.circular(24)),
              child: BottomNavigationBar(
                type: BottomNavigationBarType.fixed,
                backgroundColor: Colors.white,
                currentIndex: controller.selectedIndex,
                selectedItemColor: DoctorHomeController.primaryColor,
                unselectedItemColor: Colors.grey.shade500,
                elevation: 20,
                showUnselectedLabels: true,
                onTap: controller.onBottomNavTap,
                items: [
                  BottomNavigationBarItem(
                    icon: const Icon(Icons.home_filled),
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
                            builder: (context) => NotificationScreen()));
                      },
                    ),
                    label: 'Notifications',
                  ),
                  BottomNavigationBarItem(
                    icon: IconButton(
                      icon: const Icon(Icons.person_rounded),
                      onPressed: () {
                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => DoctorProfileView()));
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

  // -------------------------------
  // 🩷 Appointment Card
  // -------------------------------
  Widget _appointmentCard(String pet, String reason, String time) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.85),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
              color: Colors.black12.withOpacity(0.08),
              blurRadius: 6,
              offset: const Offset(0, 3))
        ],
        border: Border.all(color: Colors.grey.shade200),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "$pet\n$reason",
            style: const TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
              height: 1.4,
            ),
          ),
          Text(
            time,
            style: TextStyle(
              color: DoctorHomeController.secondaryColor,
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  // -------------------------------
  // ⚡ Quick Action Card
  // -------------------------------
  Widget _quickActionCard(String title, IconData icon) {
  return AnimatedContainer(
    duration: const Duration(milliseconds: 200),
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
        Icon(icon, color: DoctorHomeController.secondaryColor, size: 30),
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
  );
}


}
