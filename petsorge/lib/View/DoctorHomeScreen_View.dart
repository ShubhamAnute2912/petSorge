// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:superx/View/PetParentProfilePage_View.dart';
// import 'package:superx/View/petParentDashboard_View.dart';
// import 'package:superx/View/schedule_view.dart';
// import '../Controller/DoctorHomeScreen_Controller.dart';
// import 'package:superx/View/notificationScreen_View.dart';

// class DoctorHomeScreen extends StatelessWidget {
//   const DoctorHomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (_) => DoctorHomeController(),
//       child: Consumer<DoctorHomeController>(
//         builder: (context, controller, _) {
//           return Scaffold(
//             backgroundColor: DoctorHomeController.backgroundColor,
//             appBar: AppBar(
//               title: const Text(
//                 "Doctor Dashboard 🩺",
//                 style: TextStyle(
//                   fontWeight: FontWeight.w600,
//                   fontSize: 20,
//                   color: DoctorHomeController.textColor,
//                 ),
//               ),
//               backgroundColor: Colors.transparent,
//               elevation: 0,
//               centerTitle: true,
//             ),

//             body: SingleChildScrollView(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Banner
//                   Container(
//                     padding: const EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       color:
//                           DoctorHomeController.primaryColor.withOpacity(0.3),
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: Row(
//                       children: [
//                         Expanded(
//                           child: Text(
//                             "Welcome, Dr. Smith 👋\nManage your appointments efficiently.",
//                             style: TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.w600,
//                               color: DoctorHomeController.textColor,
//                             ),
//                           ),
//                         ),
//                         const Icon(Icons.local_hospital,
//                             size: 50,
//                             color: DoctorHomeController.secondaryColor),
//                       ],
//                     ),
//                   ),

//                   const SizedBox(height: 20),

//                   // Today's Appointments
//                   const Text(
//                     "Today's Appointments",
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.w600,
//                       color: DoctorHomeController.textColor,
//                     ),
//                   ),
//                   const SizedBox(height: 12),

//                   // Appointments from controller
//                   ...controller.appointments.map((appointment) {
//                     return Padding(
//                       padding: const EdgeInsets.only(bottom: 10),
//                       child: _appointmentCard(
//                         appointment.petName,
//                         appointment.breed,
//                         appointment.time,
//                       ),
//                     );
//                   }),

//                   const SizedBox(height: 25),

//                   // Quick Actions
//                   const Text(
//                     "Quick Actions",
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.w600,
//                       color: DoctorHomeController.textColor,
//                     ),
//                   ),
//                   const SizedBox(height: 10),

//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       GestureDetector(onTap: () {
//                         Navigator.of(context).push(MaterialPageRoute(builder:(context){return SchedulePage();} ));
//                       },
//                         child: _quickActionCard("My Schedule", Icons.calendar_month)),
//                       _quickActionCard("Availability", Icons.access_time_filled),
//                       _quickActionCard("Chat", Icons.chat_bubble_outline),
//                     ],
//                   ),
//                 ],
//               ),
//             ),

//             bottomNavigationBar: BottomNavigationBar(
//               currentIndex: controller.selectedIndex,
//               selectedItemColor: DoctorHomeController.primaryColor,
//               unselectedItemColor: Colors.grey,
//               onTap: controller.onBottomNavTap,
//               items:[
//           BottomNavigationBarItem(
//             icon: IconButton(icon: Icon(Icons.home_filled),
//             onPressed: (){
//               },),
//             label: 'Home',
//           ),
//           BottomNavigationBarItem(
//             icon: IconButton(icon: Icon(Icons.search_rounded),onPressed: (){},),
//             label: 'Search',
//           ),
//           BottomNavigationBarItem(
//             icon: IconButton(icon: Icon(Icons.notifications_rounded),onPressed: (){Navigator.of(context).push(MaterialPageRoute(builder: (context){return NotificationScreen();}));},),
//             label: 'Notifications',
//           ),
//           BottomNavigationBarItem(
//             icon: IconButton(icon: Icon(Icons.person_rounded),onPressed: (){Navigator.of(context).push(MaterialPageRoute(builder: (context){return PetParentProfilePage();}));},),
//             label: 'Profile',
//           ),
//         ],
//             ),
//           );
//         },
//       ),
//     );
//   }

//   // -------------------------------
//   // Helper Widgets
//   // -------------------------------

//   Widget _appointmentCard(String pet, String reason, String time) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
//       ),
//       padding: const EdgeInsets.all(14),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             "$pet\n$reason",
//             style: const TextStyle(
//               fontSize: 15,
//               fontWeight: FontWeight.w500,
//               color: DoctorHomeController.textColor,
//             ),
//           ),
//           Text(
//             time,
//             style: const TextStyle(
//               color: DoctorHomeController.secondaryColor,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _quickActionCard(String title, IconData icon) {
//     return Container(
//       width: 100,
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: const Color(0xFFFFEBD2),
//         borderRadius: BorderRadius.circular(18),
//       ),
//       child: Column(
//         children: [
//           Icon(icon,
//               color: DoctorHomeController.secondaryColor, size: 28),
//           const SizedBox(height: 8),
//           Text(title,
//               textAlign: TextAlign.center,
//               style: const TextStyle(fontSize: 13)),
//         ],
//       ),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:superx/View/PetParentProfilePage_View.dart';
// import 'package:superx/View/petParentDashboard_View.dart';
// import 'package:superx/View/schedule_view.dart';
// import '../Controller/DoctorHomeScreen_Controller.dart';
// import 'package:superx/View/notificationScreen_View.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// class DoctorHomeScreen extends StatelessWidget {
//   const DoctorHomeScreen({super.key});

//   Future<List<Map<String, dynamic>>> getTodayAcceptedAppointments() async {
//     String? docEmail = FirebaseAuth.instance.currentUser!.email!;
//     String todayDate =
//         "${DateTime.now().year}-${DateTime.now().month.toString().padLeft(2, '0')}-${DateTime.now().day.toString().padLeft(2, '0')}";

//     final doctorSnap = await FirebaseFirestore.instance
//         .collection('Doctors')
//         .where('email', isEqualTo: docEmail)
//         .limit(1)
//         .get();

//     if (doctorSnap.docs.isEmpty) return [];

//     String doctorId = doctorSnap.docs.first.id;

//     final snap = await FirebaseFirestore.instance
//         .collection('Appointments')
//         .where('to', isEqualTo: doctorId)
//         .where('isAccepted', isEqualTo: true)
//         .where('date', isEqualTo: todayDate)
//         .get();

//     return snap.docs.map((d) => d.data()).toList();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (_) => DoctorHomeController(),
//       child: Consumer<DoctorHomeController>(
//         builder: (context, controller, _) {
//           return Scaffold(
//             backgroundColor: DoctorHomeController.backgroundColor,
//             appBar: AppBar(
//               title: const Text(
//                 "Doctor Dashboard 🩺",
//                 style: TextStyle(
//                   fontWeight: FontWeight.w600,
//                   fontSize: 20,
//                   color: DoctorHomeController.textColor,
//                 ),
//               ),
//               backgroundColor: Colors.transparent,
//               elevation: 0,
//               centerTitle: true,
//             ),

//             body: SingleChildScrollView(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Banner
//                   Container(
//                     padding: const EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       color:
//                           DoctorHomeController.primaryColor.withOpacity(0.3),
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: Row(
//                       children: [
//                         Expanded(
//                           child: Text(
//                             "Welcome, Dr. Smith 👋\nManage your appointments efficiently.",
//                             style: TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.w600,
//                               color: DoctorHomeController.textColor,
//                             ),
//                           ),
//                         ),
//                         const Icon(Icons.local_hospital,
//                             size: 50,
//                             color: DoctorHomeController.secondaryColor),
//                       ],
//                     ),
//                   ),

//                   const SizedBox(height: 20),

//                   const Text(
//                     "Today's Appointments",
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.w600,
//                       color: DoctorHomeController.textColor,
//                     ),
//                   ),
//                   const SizedBox(height: 12),

//                   // ✅ Replace with FutureBuilder to load filtered appointments
//                   FutureBuilder(
//                     future: getTodayAcceptedAppointments(),
//                     builder: (context, snapshot) {
//                       if (!snapshot.hasData) {
//                         return const Center(
//                             child: CircularProgressIndicator());
//                       }

//                       var list = snapshot.data!;
//                       if (list.isEmpty) {
//                         return const Text(
//                           "No Appointments Today ✅",
//                           style: TextStyle(color: Colors.grey),
//                         );
//                       }

//                       return Column(
//                         children: list.map((data) {
//                           return Padding(
//                             padding: const EdgeInsets.only(bottom: 10),
//                             child: _appointmentCard(
//                               data['petBreed'] ?? "Pet",
//                               data['appointmentType'] ?? "Reason",
//                               data['time'] ?? "--",
//                             ),
//                           );
//                         }).toList(),
//                       );
//                     },
//                   ),

//                   const SizedBox(height: 25),

//                   const Text(
//                     "Quick Actions",
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.w600,
//                       color: DoctorHomeController.textColor,
//                     ),
//                   ),
//                   const SizedBox(height: 10),

//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       GestureDetector(onTap: () {
//                         Navigator.of(context).push(MaterialPageRoute(builder:(context){return SchedulePage();} ));
//                       },
//                           child: _quickActionCard("My Schedule", Icons.calendar_month)),
//                       _quickActionCard("Availability", Icons.access_time_filled),
//                       _quickActionCard("Chat", Icons.chat_bubble_outline),
//                     ],
//                   ),
//                 ],
//               ),
//             ),

//             bottomNavigationBar: BottomNavigationBar(
//               currentIndex: controller.selectedIndex,
//               selectedItemColor: DoctorHomeController.primaryColor,
//               unselectedItemColor: Colors.grey,
//               onTap: controller.onBottomNavTap,
//               items:[
//                 BottomNavigationBarItem(
//                   icon: IconButton(icon: Icon(Icons.home_filled),
//                     onPressed: (){},
//                   ),
//                   label: 'Home',
//                 ),
//                 BottomNavigationBarItem(
//                   icon: IconButton(icon: Icon(Icons.search_rounded),onPressed: (){},),
//                   label: 'Search',
//                 ),
//                 BottomNavigationBarItem(
//                   icon: IconButton(icon: Icon(Icons.notifications_rounded),
//                       onPressed: (){
//                         Navigator.of(context).push(
//                             MaterialPageRoute(builder: (context){
//                               return NotificationScreen();
//                             }));
//                       }),
//                   label: 'Notifications',
//                 ),
//                 BottomNavigationBarItem(
//                   icon: IconButton(icon: Icon(Icons.person_rounded),
//                       onPressed: (){
//                         Navigator.of(context).push(
//                             MaterialPageRoute(builder: (context){
//                               return PetParentProfilePage();
//                             }));
//                       }),
//                   label: 'Profile',
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }

//   // -------------------------------
//   // Helper Widgets ✅ (Unchanged)
//   // -------------------------------
//   Widget _appointmentCard(String pet, String reason, String time) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
//       ),
//       padding: const EdgeInsets.all(14),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             "$pet\n$reason",
//             style: const TextStyle(
//               fontSize: 15,
//               fontWeight: FontWeight.w500,
//               color: DoctorHomeController.textColor,
//             ),
//           ),
//           Text(
//             time,
//             style: const TextStyle(
//               color: DoctorHomeController.secondaryColor,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _quickActionCard(String title, IconData icon) {
//     return Container(
//       width: 100,
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: const Color(0xFFFFEBD2),
//         borderRadius: BorderRadius.circular(18),
//       ),
//       child: Column(
//         children: [
//           Icon(icon,
//               color: DoctorHomeController.secondaryColor, size: 28),
//           const SizedBox(height: 8),
//           Text(title,
//               textAlign: TextAlign.center,
//               style: const TextStyle(fontSize: 13)),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:superx/View/PetParentProfilePage_View.dart';
import 'package:superx/View/petParentDashboard_View.dart';
import 'package:superx/View/schedule_view.dart';
import '../Controller/DoctorHomeScreen_Controller.dart';
import 'package:superx/View/notificationScreen_View.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DoctorHomeScreen extends StatelessWidget {
  const DoctorHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => DoctorHomeController(),
      child: Consumer<DoctorHomeController>(
        builder: (context, controller, _) {
          return Scaffold(
            backgroundColor: DoctorHomeController.backgroundColor,
            appBar: AppBar(
              title: const Text(
                "Doctor Dashboard 🩺",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 20,
                  color: DoctorHomeController.textColor,
                ),
              ),
              backgroundColor: Colors.transparent,
              elevation: 0,
              centerTitle: true,
            ),

            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Banner
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: DoctorHomeController.primaryColor.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            "Welcome, Dr. Smith 👋\nManage your appointments efficiently.",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: DoctorHomeController.textColor,
                            ),
                          ),
                        ),
                        const Icon(
                          Icons.local_hospital,
                          size: 50,
                          color: DoctorHomeController.secondaryColor,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "Today's Appointments",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: DoctorHomeController.textColor,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // ✅ Correct StreamBuilder placement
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
                            return const Text(
                              "No Appointments Today ✅",
                              style: TextStyle(color: Colors.grey),
                            );
                          }

                          return Column(
                            children: list.map((doc) {
                              var data =
                                  doc.data() as Map<String, dynamic>;

                              return Padding(
                                padding:
                                    const EdgeInsets.only(bottom: 10),
                                child: _appointmentCard(
                                  data['petBreed'] ?? "Pet",
                                  data['appointmentType'] ?? "Reason",
                                  data['time'] ?? "--",
                                ),
                              );
                            }).toList(),
                          );
                        },
                      );
                    },
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    "Quick Actions",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: DoctorHomeController.textColor,
                    ),
                  ),
                  const SizedBox(height: 10),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => SchedulePage()));
                        },
                        child: _quickActionCard(
                            "My Schedule", Icons.calendar_month),
                      ),
                      _quickActionCard(
                          "Availability", Icons.access_time_filled),
                      _quickActionCard(
                          "Chat", Icons.chat_bubble_outline),
                    ],
                  ),
                ],
              ),
            ),

            bottomNavigationBar: BottomNavigationBar(
              currentIndex: controller.selectedIndex,
              selectedItemColor: DoctorHomeController.primaryColor,
              unselectedItemColor: Colors.grey,
              onTap: controller.onBottomNavTap,
              items: [
                BottomNavigationBarItem(
                  icon: IconButton(
                    icon: const Icon(Icons.home_filled),
                    onPressed: () {},
                  ),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: IconButton(
                    icon: const Icon(Icons.search_rounded),
                    onPressed: () {},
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
                          builder: (context) => PetParentProfilePage()));
                    },
                  ),
                  label: 'Profile',
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // -------------------------------
  // Helper Widgets ✅ (Unchanged)
  // -------------------------------
  Widget _appointmentCard(String pet, String reason, String time) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      padding: const EdgeInsets.all(14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "$pet\n$reason",
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: DoctorHomeController.textColor,
            ),
          ),
          Text(
            time,
            style: const TextStyle(
              color: DoctorHomeController.secondaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _quickActionCard(String title, IconData icon) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFEBD2),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Icon(icon,
              color: DoctorHomeController.secondaryColor, size: 28),
          const SizedBox(height: 8),
          Text(title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13)),
        ],
      ),
    );
  }
}

