import 'package:flutter/material.dart';
import 'package:superx/View/EditPetProfilePage_View.dart';
import 'package:superx/View/EditUserProfile_View.dart';
import 'package:superx/View/LoginScreen_View.dart';
import 'package:superx/View/notificationScreen_View.dart';
import 'package:superx/View/doctorview_View.dart';
import 'package:superx/View/petParentDashboard_View.dart';
import 'package:superx/View/trainerview_View.dart';
import 'package:superx/View/PetParentProfilePage_View.dart';

class PetParentProfilePage extends StatefulWidget {
  const PetParentProfilePage({super.key});

  @override
  State<PetParentProfilePage> createState() => _PetParentProfilePageState();
}

class _PetParentProfilePageState extends State<PetParentProfilePage> {
  // Theme colors
  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color backBottomColor = const Color(0xFFFFEBD2);
  static const Color textColor = Color(0xFF3A3A3A);

  int _selectedIndex = 3; // Profile tab active

  List<Map<String, String>> pets = [
    {"name": "Buddy", "image": "https://cdn-icons-png.flaticon.com/512/616/616408.png"},
    {"name": "Milo", "image": "https://cdn-icons-png.flaticon.com/512/616/616430.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              accountName: const Text("John Doe"),
              accountEmail: const Text("johndoe@gmail.com"),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, color: Colors.grey, size: 40),
              ),
              decoration: const BoxDecoration(
                color: primaryColor,
              ),
            ),
            ListTile(
              leading: const Icon(Icons.pets_outlined, color: textColor),
              title: const Text("Manage Pet Profiles"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.notifications_outlined, color: textColor),
              title: const Text("Notification Settings"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.info_outline, color: textColor),
              title: const Text("About Us"),
              onTap: () {},
            ),
            const Spacer(),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.redAccent),
              title: const Text("Logout", style: TextStyle(color: Colors.redAccent)),
              onTap: () {
                Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context){return PetSorgeLoginPage();}), (route)=> false);
              },
            ),
          ],
        ),
      ),

      appBar: AppBar(
        title: const Text(
          "My Profile",
          style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: textColor),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 45,
              backgroundColor: secondaryColor,
              child: Icon(Icons.person, color: Colors.white, size: 50),
            ),
            const SizedBox(height: 10),
            const Text("John Doe",
                style: TextStyle(
                    fontSize: 20, fontWeight: FontWeight.w600, color: textColor)),
            const Text("Pet Parent", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 10),

            ElevatedButton.icon(
              onPressed: () {
                Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => const EditUserProfile()));
              },
              icon: const Icon(Icons.edit, size: 18),
              label: const Text("Edit Profile"),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                shape:
                    RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
            ),

            const SizedBox(height: 25),

            // Pet Profiles Section
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Your Pets",
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold, color: textColor),
              ),
            ),
            const SizedBox(height: 15),

            SizedBox(
              height: 110,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: pets.length + 1,
                itemBuilder: (context, index) {
                  // Add Pet Button
                  if (index == pets.length) {
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const EditPetProfilePage(petName: ""),
                          ),
                        );
                      },
                      child: Container(
                        margin: const EdgeInsets.only(right: 15),
                        child: Column(
                          children: [
                            CircleAvatar(
                              radius: 40,
                              backgroundColor: primaryColor.withOpacity(0.3),
                              child:
                                  const Icon(Icons.add, color: primaryColor, size: 35),
                            ),
                            const SizedBox(height: 5),
                            const Text("Add Pet",
                                style: TextStyle(
                                    fontWeight: FontWeight.w500, color: textColor)),
                          ],
                        ),
                      ),
                    );
                  }

                  final pet = pets[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              EditPetProfilePage(petName: pet["name"] ?? ""),
                        ),
                      );
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 15),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 40,
                            backgroundImage: NetworkImage(pet["image"]!),
                            backgroundColor: Colors.grey[200],
                          ),
                          const SizedBox(height: 5),
                          Text(pet["name"] ?? "",
                              style: const TextStyle(
                                  fontWeight: FontWeight.w500, color: textColor)),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      // 🐾 Themed Bottom Navigation Bar (same as HomeScreen)
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: backBottomColor,
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        selectedItemColor: primaryColor,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() => _selectedIndex = index);
          switch (index) {
            case 0:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const PetParentHomeScreen()),
              );
              break;
            case 1:
              // Search (you can link search screen later)
              break;
            case 2:
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NotificationScreen(userType: 'doctor'),
                ),
              );
              break;
            case 3:
              // Already on Profile
              break;
          }
        },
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
}
