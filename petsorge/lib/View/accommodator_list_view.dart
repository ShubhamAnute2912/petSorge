// accommodator_list_view.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:superx/Controller/accommodator_list_controller.dart';
import 'package:superx/Model/accommodator_list_model.dart';
import 'package:superx/Model/accommodator.dart' hide Accommodator;
import 'package:superx/View/accommodator_detail_screen.dart';
import 'package:superx/View/petParentDashboard_View.dart';
import 'package:superx/View/notificationScreen_View.dart';
import 'package:superx/View/PetParentProfilePage_View.dart';

class AccommodatorListView extends StatelessWidget {
  const AccommodatorListView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AccommodatorListController(),
      child: const AccommodatorHomeScreen(),
    );
  }
}

class AccommodatorHomeScreen extends StatelessWidget {
  const AccommodatorHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<AccommodatorListController>(context);

    return Scaffold(
      backgroundColor: controller.backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),

              // Banner
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: controller.primaryColor.withOpacity(0.8),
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
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    Icon(Icons.pets,
                        size: 48, color: Colors.white.withOpacity(0.6)),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Search Field
              TextField(
                onSubmitted: controller.onSearch,
                decoration: InputDecoration(
                  hintText: "Search for pet stay services...",
                  hintStyle: const TextStyle(color: Colors.grey),
                  prefixIcon: Icon(Icons.search, color: controller.secondaryColor),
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
              Text(
                "Nearby Accommodators",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: controller.textColor,
                ),
              ),
              const SizedBox(height: 8),

              // List of accommodators
              Expanded(
                child: ListView.builder(
                  itemCount: controller.accommodators.length,
                  itemBuilder: (context, index) {
                    final acc = controller.accommodators[index];
                    return _accommodatorCard(context, controller, acc);
                  },
                ),
              ),
            ],
          ),
        ),
      ),

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: controller.selectedIndex,
        onTap: controller.onBottomNavTap,
        selectedItemColor: controller.primaryColor,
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
                        const NotificationScreen(userType: 'doctor')));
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
    );
  }

  Widget _accommodatorCard(BuildContext context, AccommodatorListController controller, Accommodator acc) {
  return GestureDetector(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => AccommodatorDetailScreen(accommodator: acc),
        ),
      );
    },
    child: Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: ListTile(
        leading: CircleAvatar(
          radius: 28,
          backgroundImage: NetworkImage(acc.imageUrl),
        ),
        title: Text(
          acc.name,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: controller.textColor,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(acc.type, style: TextStyle(color: controller.secondaryColor)),
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.star, color: controller.primaryColor, size: 16),
                const SizedBox(width: 4),
                Text("${acc.rating}", style: TextStyle(color: controller.textColor)),
                const SizedBox(width: 16),
                const Icon(Icons.location_on, color: Colors.grey, size: 16),
                const SizedBox(width: 4),
                Text("${acc.distance} km", style: TextStyle(color: controller.textColor)),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

  
}

}



