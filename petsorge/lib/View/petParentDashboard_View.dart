import 'package:flutter/material.dart';
import 'package:superx/View/accommodator_list_view.dart';
import 'package:superx/View/PetParentProfilePage_View.dart';
import 'package:superx/View/chatHealthAssistant_view.dart';
import 'package:superx/View/doctorDetailScreen_View.dart';
import 'package:superx/View/doctorview_View.dart';
import 'package:superx/View/notificationScreen_View.dart';
import 'package:superx/View/trainerview_View.dart';

class PetParentHomeScreen extends StatefulWidget {
  const PetParentHomeScreen({super.key});

  @override
  State<PetParentHomeScreen> createState() => _PetParentHomeScreenState();
}

class _PetParentHomeScreenState extends State<PetParentHomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    Center(child: Text('Home Page Content')),
    Center(child: Text('Search Page Content')),
    Center(child: Text('Notifications Page Content')),
    Center(child: Text('Profile Page Content')),
  ];

  // Colors
  static const Color primaryColor = Color(0xFFF7B267); // Warm Apricot
  static const Color secondaryColor = Color(0xFFDAB49D); // Light Brown
  static const Color backgroundColor = Color(0xFFFFF8F0); // Soft background
  static const Color textColor = Color(0xFF3A3A3A);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(
          "Welcome to PetSorge 🐾",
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
            // Header banner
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
                      "Find trusted care for your pet easily!",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: textColor,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Image.asset(
                    'assets/pet_care.png',
                    height: 70,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Search bar
            TextField(
              decoration: InputDecoration(
                hintText: "Search for services...",
                prefixIcon: const Icon(Icons.search, color: secondaryColor),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
                fillColor: const Color(0xFFFFF1E0),
                filled: true,
              ),
            ),

            const SizedBox(height: 25),

            // Services Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Our Services",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    foregroundColor: primaryColor,
                  ),
                  child: const Text("See All"),
                ),
              ],
            ),

            const SizedBox(height: 10),

            SizedBox(
              height: 110,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  GestureDetector(child: _serviceCard("Temporary Stay", Icons.home_filled),
                  onTap:(){Navigator.of(context).push(MaterialPageRoute(builder: (context){return AccommodatorListView();}));},),
                  GestureDetector(child: _serviceCard("Trainers", Icons.sports_gymnastics),
                  onTap: (){Navigator.of(context).push(MaterialPageRoute(builder: (context){return TrainerApp();}));},),
                  GestureDetector(child: _serviceCard("Find Doctors", Icons.local_hospital),
                  onTap: () {Navigator.of(context).push(MaterialPageRoute(builder: (context){return DoctorViewApp();}));},),
                  GestureDetector(child: _serviceCard("Health Monitoring", Icons.monitor_heart),
                  onTap: () {Navigator.of(context).push(MaterialPageRoute(builder: (context){return PetChatScreen();}));},),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Best Specialists Nearby",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            ),

            const SizedBox(height: 12),

            // Example Specialists
            GestureDetector(
              onTap: (){
                Navigator.of(context).push(MaterialPageRoute(builder: (context){return DoctorDetailScreen();}));
              },
              child: _specialistCard(
                "Dr. Arya Patel",
                "Veterinary Surgeon",
                "assets/doctor1.png",
                4.9,
                1.2,
              ),
            ),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: (){
                Navigator.of(context).push(MaterialPageRoute(builder: (context){return DoctorDetailScreen();}));
              },
              child: _specialistCard(
                "Dr. Ravi Sharma",
                "Pet Nutrition Expert",
                "assets/doctor1.png",
                4.8,
                2.0,
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: primaryColor,
        unselectedItemColor: Colors.grey,
        items:[
          BottomNavigationBarItem(
            icon: IconButton(icon: Icon(Icons.home_filled),onPressed: (){Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context){return PetParentHomeScreen();}));},),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: IconButton(icon: Icon(Icons.search_rounded),onPressed: (){},),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: IconButton(icon: Icon(Icons.notifications_rounded),onPressed: (){Navigator.of(context).push(MaterialPageRoute(builder: (context){return NotificationScreen(userType: 'doctor',);}));},),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: IconButton(icon: Icon(Icons.person_rounded),onPressed: (){Navigator.of(context).push(MaterialPageRoute(builder: (context){return PetParentProfilePage();}));},),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _serviceCard(String title, IconData icon) {
    return Container(
      width: 110,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFEBD2),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 36, color: secondaryColor),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _specialistCard(String name, String field, String image, double rating, double distance) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.brown.shade100.withOpacity(0.3),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: AssetImage(image),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  field,
                  style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.star_rounded, color: Colors.amber, size: 16),
                    Text("$rating"),
                    const SizedBox(width: 10),
                    const Icon(Icons.location_on_rounded, color: Colors.redAccent, size: 16),
                    Text("$distance km"),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
