// accommodator_list_view.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:superx/Controller/accommodator_list_controller.dart';
import 'package:superx/Model/fetchAccommodatorList.dart';
import 'package:superx/View/accommodator_detail_screen.dart';
import 'package:superx/View/petParentDashboard_View.dart';
import 'package:superx/View/notificationScreen_View.dart';
import 'package:superx/View/PetParentProfilePage_View.dart';

class AccommodatorViewApp extends StatelessWidget {
  static const Color primaryColor = Color(0xFFF7B267);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color textColor = Color(0xFF3A3A3A);

  const AccommodatorViewApp({super.key});

  @override
  Widget build(BuildContext context) {

   // final acc = Provider.of<AccommodatorListController>(context);
    return MaterialApp(
      title: 'Accommodator Finder',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: primaryColor,
        scaffoldBackgroundColor: backgroundColor,
        appBarTheme: const AppBarTheme(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
        ),
      ),
      home: ChangeNotifierProvider(
        create: (_) => AccommodatorListController(),
        child: const AccommodatorListScreen(),
      ),
    );
  }
}

class AccommodatorListScreen extends StatelessWidget {
  const AccommodatorListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<AccommodatorListController>(context);

    return Scaffold(
      backgroundColor: AccommodatorViewApp.backgroundColor,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: controller.selectedIndex,
        onTap: controller.onBottomNavTap,
        selectedItemColor: AccommodatorViewApp.primaryColor,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(
            icon: IconButton(
              icon: const Icon(Icons.home_filled),
              onPressed: () {
                Navigator.of(context).pushReplacement(MaterialPageRoute(
                    builder: (context) => const PetParentHomeScreen()));
              },
            ),
            label: 'Home',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.search_rounded),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: IconButton(
              icon: const Icon(Icons.notifications_rounded),
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) =>
                        const NotificationScreen(userType: 'petParent')));
              },
            ),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: IconButton(
              icon: const Icon(Icons.person_rounded),
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) => const PetParentProfilePage()));
              },
            ),
            label: 'Profile',
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Banner
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AccommodatorViewApp.primaryColor.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        "Find the Best Temporary Stay for Your Pet!",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: AccommodatorViewApp.textColor,
                        ),
                      ),
                    ),
                    Icon(Icons.pets,
                        size: 48,
                        color: Colors.white.withOpacity(0.6)),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Search
              TextField(
                onSubmitted: controller.onSearch,
                decoration: InputDecoration(
                  hintText: "Search accommodators...",
                  hintStyle: const TextStyle(color: Colors.grey),
                  prefixIcon: const Icon(Icons.search,
                      color: AccommodatorViewApp.secondaryColor),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Nearby Accommodators",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AccommodatorViewApp.textColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // List
              Expanded(
                child: controller.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : controller.accommodators.isEmpty
                        ? const Center(
                            child: Text(
                              "No accommodators found.",
                              style: TextStyle(
                                  color: AccommodatorViewApp.secondaryColor,
                                  fontSize: 16),
                            ),
                          )
                        : ListView.builder(
                            itemCount: controller.accommodators.length,
                            itemBuilder: (context, index) {
                              final acc = controller.accommodators[index];
                              return _accommodatorCard(context, acc);
                            },
                          ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  
  
  Widget _accommodatorCard(BuildContext context, fetchAccommodatorList acc) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => AccommodatorDetailScreen(accommodator: acc),
        ),
      ),
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 2,
        child: ListTile(
          leading: CircleAvatar(
            radius: 28,
            backgroundImage: acc.imageUrl.isNotEmpty
                ? NetworkImage(acc.imageUrl)
                : const AssetImage("assets/placeholder_pet.png")
                    as ImageProvider,
          ),
          title: Row(
            children: [
              Text(
                acc.name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AccommodatorViewApp.textColor,
                ),
              ),
              const SizedBox(width: 5),
              (acc.isVerified)?Icon(Icons.verified_rounded,color: Colors.blue,size:17):Text(""),
            ],
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(acc.type,
                  style: const TextStyle(
                      color: AccommodatorViewApp.secondaryColor)),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.star,
                      color: AccommodatorViewApp.primaryColor, size: 16),
                  const SizedBox(width: 4),
                  Text("${acc.rating}",
                      style: const TextStyle(
                          color: AccommodatorViewApp.textColor)),
                  const SizedBox(width: 16),
                  const Icon(Icons.location_on, color: Colors.grey, size: 16),
                  const SizedBox(width: 4),
                  Text("${acc.distance} km",
                      style: const TextStyle(
                          color: AccommodatorViewApp.textColor)),
                       
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }


}
