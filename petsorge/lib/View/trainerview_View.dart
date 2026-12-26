import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:superx/Controller/trainer_list_controller.dart';
import 'package:superx/Model/fetchTrainerList.dart';
import 'package:superx/View/TrainerDetailScreen.dart';
import 'package:superx/View/petParentDashboard_View.dart';
import 'package:superx/View/notificationScreen_View.dart';
import 'package:superx/View/PetParentProfilePage_View.dart';

class TrainerViewApp extends StatelessWidget {
  static const Color primaryColor = Color(0xFFF7B267);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backBottomColor = Color(0xFFFFEBD2);
  static const Color textColor = Color(0xFF3A3A3A);

  const TrainerViewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Trainer Finder',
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
        create: (_) => TrainerListController(),
        child: const TrainerListScreen(),
      ),
    );
  }
}

class TrainerListScreen extends StatefulWidget {
  const TrainerListScreen({super.key});
  static const Color backBottomColor = Color(0xFFFFEBD2);

  @override
  State<TrainerListScreen> createState() => _TrainerListScreenState();
}

class _TrainerListScreenState extends State<TrainerListScreen> {
  String? selectedCity;

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<TrainerListController>(context);

    // ✅ Extract unique list of cities
    final List<String> cities = controller.trainers
        .map((t) => t.city.trim())
        .where((city) => city.isNotEmpty)
        .toSet()
        .toList();

    // ✅ Filter trainers based on city
    final filteredList = (selectedCity == null || selectedCity!.isEmpty)
        ? controller.trainers
        : controller.trainers
            .where((t) => t.city.toLowerCase() == selectedCity!.toLowerCase())
            .toList();

    return Scaffold(
      backgroundColor: TrainerViewApp.backgroundColor,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 8,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          backgroundColor: TrainerListScreen.backBottomColor,
          type: BottomNavigationBarType.fixed,
          currentIndex: controller.selectedIndex,
          onTap: controller.onBottomNavTap,
          selectedItemColor: TrainerViewApp.primaryColor,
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
                      builder: (context) => const NotificationScreen()));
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
                  color: TrainerViewApp.primaryColor.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        "Find the Best Trainer for Your Pet!",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: TrainerViewApp.textColor,
                        ),
                      ),
                    ),
                    Icon(Icons.pets,
                        size: 48, color: Colors.white.withOpacity(0.6)),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // ✅ Filter Dropdown (replaces search bar)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selectedCity,
                    hint: const Text(
                      "Apply Filter - Select City",
                      style: TextStyle(color: Colors.grey),
                    ),
                    isExpanded: true,
                    icon: const Icon(Icons.arrow_drop_down,
                        color: TrainerViewApp.secondaryColor),
                    items: [
                      const DropdownMenuItem<String>(
                        value: '',
                        child: Text("All Cities"),
                      ),
                      ...cities.map((city) => DropdownMenuItem<String>(
                            value: city,
                            child: Text(city),
                          )),
                    ],
                    onChanged: (value) {
                      setState(() {
                        selectedCity = value!.isEmpty ? null : value;
                      });
                    },
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Available Trainers",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: TrainerViewApp.textColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // List
              Expanded(
                child: controller.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : filteredList.isEmpty
                        ? const Center(
                            child: Text(
                              "No trainers found.",
                              style: TextStyle(
                                  color: TrainerViewApp.secondaryColor,
                                  fontSize: 16),
                            ),
                          )
                        : ListView.builder(
                            itemCount: filteredList.length,
                            itemBuilder: (context, index) {
                              final trainer = filteredList[index];
                              return _trainerCard(context, trainer);
                            },
                          ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _trainerCard(BuildContext context, fetchTrainerList trainer) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => TrainerDetailScreen(trainer: trainer),
        ),
      ),
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 2,
        child: ListTile(
          leading: CircleAvatar(
            radius: 28,
            backgroundImage: trainer.profileImageUrl.isNotEmpty
                ? NetworkImage(trainer.profileImageUrl)
                : const AssetImage("assets/placeholder_pet.png")
                    as ImageProvider,
          ),
          title: Text(
            trainer.name,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: TrainerViewApp.textColor,
            ),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(trainer.specialty,
                  style:
                      const TextStyle(color: TrainerViewApp.secondaryColor)),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.star,
                      color: TrainerViewApp.primaryColor, size: 16),
                  const SizedBox(width: 4),
                  Text("${trainer.rating}",
                      style:
                          const TextStyle(color: TrainerViewApp.textColor)),
                  const SizedBox(width: 16),
                  const Icon(Icons.location_on, color: Colors.grey, size: 16),
                  const SizedBox(width: 4),
                  Text("${trainer.city}",
                      style:
                          const TextStyle(color: TrainerViewApp.textColor)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
