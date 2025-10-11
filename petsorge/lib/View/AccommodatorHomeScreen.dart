import 'package:flutter/material.dart';
import 'package:superx/View/notificationScreen.dart';

class AccommodatorHomeScreen_page extends StatefulWidget {
  const AccommodatorHomeScreen_page({super.key});

  @override
  State<AccommodatorHomeScreen_page> createState() => _AccommodatorHomeScreenState();
}

class _AccommodatorHomeScreenState extends State<AccommodatorHomeScreen_page> {
  static const Color primaryColor = Color(0xFFF7B267); // Warm apricot
  static const Color secondaryColor = Color(0xFFDAB49D); // Light brown
  static const Color backgroundColor = Color(0xFFFFF8F0); // Soft beige
  static const Color textColor = Color(0xFF3A3A3A); // Dark grey

  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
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
            // 🔸 Banner Section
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
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: textColor,
                      ),
                    ),
                  ),
                  const Icon(Icons.home_work_rounded, size: 50, color: secondaryColor),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // 🔸 Current Bookings Section
            const Text(
              "Your Current Bookings",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            ),
            const SizedBox(height: 12),

            _bookingCard("Max", "Check-in: 10 Oct", "Check-out: 12 Oct", "Ongoing"),
            const SizedBox(height: 10),
            _bookingCard("Coco", "Check-in: 14 Oct", "Check-out: 17 Oct", "Upcoming"),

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
                _quickActionCard("My Bookings", Icons.book_online, () {
                  // Add navigation to bookings list
                }),
                _quickActionCard("Add Availability", Icons.add_circle_outline, () {
                  // Add navigation to availability setup
                }),
                _quickActionCard("My Reviews", Icons.reviews_rounded, () {
                  // Add navigation to reviews screen
                }),
              ],
            ),

            const SizedBox(height: 30),

            // 🔸 Reviews Section (sample view)
            const Text(
              "Recent Reviews",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            ),
            const SizedBox(height: 10),

            _reviewCard("John D.", "Great host! My dog was very comfortable.", 5),
            const SizedBox(height: 10),
            _reviewCard("Priya S.", "Clean place and regular updates. Recommended!", 4),
          ],
        ),
      ),

      // 🔸 Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: primaryColor,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: [
          const BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
          BottomNavigationBarItem(
            icon: IconButton(
              icon: const Icon(Icons.notifications_rounded),
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) =>
                        const NotificationScreen(userType: 'accommodator')));
              },
            ),
            label: 'Notifications',
          ),
          const BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  // 🔹 Booking Card
  Widget _bookingCard(String petName, String checkIn, String checkOut, String status) {
    Color statusColor;
    switch (status) {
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
              Text(petName,
                  style: const TextStyle(
                      fontWeight: FontWeight.w600, fontSize: 16, color: textColor)),
              const SizedBox(height: 4),
              Text("$checkIn\n$checkOut",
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

  // 🔹 Quick Action Card
  Widget _quickActionCard(String title, IconData icon, VoidCallback onTap) {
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
  Widget _reviewCard(String name, String comment, int rating) {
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
                      index < rating ? Icons.star_rounded : Icons.star_border_rounded,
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
