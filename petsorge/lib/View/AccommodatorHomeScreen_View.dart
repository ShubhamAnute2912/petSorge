import 'package:flutter/material.dart';
import 'package:superx/View/PetParentProfilePage_View.dart';
import 'package:superx/View/accommodatorProfile_view.dart';
import 'package:superx/View/notificationScreen_View.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:superx/Controller/AccommodatorHomeScreen_Controller.dart';
import 'package:superx/Model/AccommodatorHomeScreen_Model.dart';
import 'package:superx/View/notificationScreen_View.dart';
import 'package:superx/View/petParentDashboard_View.dart';
import 'package:superx/View/searchScreen_View.dart';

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
            backgroundColor: backgroundColor,
            appBar: AppBar(
              title: const Text(  
                "Accommodator Dashboard 🏠",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 20,
                  color: textColor,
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
                  // 🔸 Banner
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: primaryColor.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            "Welcome back 👋\nManage your pet stays and availability here.",
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                              color: textColor,
                            ),
                          ),
                        ),
                        const Icon(Icons.home_work_rounded,
                            size: 50, color: secondaryColor),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  // 🔸 Current Bookings
                  const Text(
                    "Your Current Bookings",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 12),

                  Column(
                    children: controller.bookings
                        .map((b) => Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: _bookingCard(b),
                            ))
                        .toList(),
                  ),

                  const SizedBox(height: 30),

                  // 🔸 Quick Actions
                  const Text(
                    "Quick Actions",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 12),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _quickActionCard("My Bookings", Icons.book_online, () {}),
                      _quickActionCard("Add Availability", Icons.add_circle_outline, () {}),
                      _quickActionCard("My Reviews", Icons.reviews_rounded, () {}),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // 🔸 Reviews
                  const Text(
                    "Recent Reviews",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 10),

                  Column(
                    children: controller.reviews
                        .map((r) => Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: _reviewCard(r),
                            ))
                        .toList(),
                  ),
                ],
              ),
            ),

            bottomNavigationBar: BottomNavigationBar(
              currentIndex: controller.selectedIndex,
              selectedItemColor: primaryColor,
              unselectedItemColor: Colors.grey,
              onTap: controller.onTabChange,
              items:[
          BottomNavigationBarItem(
            icon: IconButton(icon: Icon(Icons.home_filled),onPressed: (){},),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: IconButton(icon: Icon(Icons.search_rounded),onPressed: (){Navigator.of(context).push(MaterialPageRoute(builder: (context){return SearchScreen();}));},),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: IconButton(icon: Icon(Icons.notifications_rounded),onPressed: (){Navigator.of(context).push(MaterialPageRoute(builder: (context){return NotificationScreen();}));},),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: IconButton(icon: Icon(Icons.person_rounded),onPressed: (){Navigator.of(context).push(MaterialPageRoute(builder: (context){return AccommodatorProfileView();}));},),
            label: 'Profile',
          ),
        ],
            ),
          );
        },
      ),
    );
  }

  // 🔹 Booking Card
  static Widget _bookingCard(BookingModel booking) {
    Color statusColor;
    switch (booking.status) {
      case "Ongoing":
        statusColor = Colors.green;
        break;
      case "Upcoming":
        statusColor = Colors.orange;
        break;
      default:
        statusColor = Colors.grey;
    }

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(booking.petName,
                  style: const TextStyle(
                      fontWeight: FontWeight.w600, fontSize: 16, color: textColor)),
              const SizedBox(height: 4),
              Text("${booking.checkIn}\n${booking.checkOut}",
                  style: TextStyle(color: Colors.grey.shade700, fontSize: 13)),
            ],
          ),
          Text(
            booking.status,
            style: TextStyle(
              color: statusColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // 🔹Quick Action Card
  static Widget _quickActionCard(String title, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFFFFEBD2),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            Icon(icon, color: secondaryColor, size: 28),
            const SizedBox(height: 8),
            Text(title,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }

  // 🔹 Review Card
  static Widget _reviewCard(ReviewModel review) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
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
                Text(review.reviewerName,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                        color: textColor)),
                const SizedBox(height: 4),
                Row(
                  children: List.generate(
                    5,
                    (index) => Icon(
                      index < review.rating
                          ? Icons.star_rounded
                          : Icons.star_border_rounded,
                      color: Colors.amber,
                      size: 18,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(review.comment,
                    style: TextStyle(color: Colors.grey.shade700, fontSize: 13)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
