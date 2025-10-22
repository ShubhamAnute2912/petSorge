import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:superx/View/PetParentProfilePage_View.dart';
import 'package:superx/View/notificationScreen_View.dart';
import 'package:superx/View/petParentDashboard_View.dart';
import '../Controller/doctorview_Controller.dart';
import 'package:superx/View/doctorDetailScreen_View.dart';

void main() => runApp(const DoctorViewApp());

class DoctorViewApp extends StatelessWidget {
  static const Color primaryColor = Color(0xFFF7B267);
  static const Color backgroundColor = Color(0xFFFFF8F0);

  const DoctorViewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Veterinary App',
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
        create: (_) => DoctorController(),
        child: const MultiDoctor(),
      ),
    );
  }
}

class MultiDoctor extends StatelessWidget {
  const MultiDoctor({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<DoctorController>(context);

    return Scaffold(
      backgroundColor: DoctorController.backgroundColor,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: controller.selectedIndex,
        onTap: controller.onBottomNavTap,
        selectedItemColor: DoctorController.primaryColor,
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
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Location
              Row(
                children: const [
                  Icon(Icons.location_on, color: DoctorController.primaryColor),
                  SizedBox(width: 8),
                  Text("London, UK",
                      style: TextStyle(fontSize: 16, color: DoctorController.textColor)),
                ],
              ),
              const SizedBox(height: 16),

              // Banner
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: DoctorController.primaryColor.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        "Let's Find a Specialist Doctor for Your Pet!",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: DoctorController.textColor,
                        ),
                      ),
                    ),
                    Icon(Icons.pets, size: 48, color: Colors.white.withOpacity(0.6)),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Search
              TextField(
                onSubmitted: controller.onSearch,
                decoration: InputDecoration(
                  hintText: "Search",
                  hintStyle: const TextStyle(color: Colors.grey),
                  prefixIcon: const Icon(Icons.search, color: DoctorController.secondaryColor),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Services
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Our Services",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: DoctorController.textColor,
                      )),
                  GestureDetector(
                    onTap: () => print("See All Services clicked"),
                    child: const Text("See All",
                        style: TextStyle(color: DoctorController.primaryColor)),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _serviceItem(context, "Vaccinations"),
                  _serviceItem(context, "Operations"),
                  _serviceItem(context, "Behaviorals"),
                  _serviceItem(context, "Dentistry"),
                ],
              ),
              const SizedBox(height: 16),

              const Text("Best Specialists Nearby",
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: DoctorController.textColor)),
              const SizedBox(height: 8),

              // Doctor List
              Expanded(
                child: ListView.builder(
                  itemCount: controller.doctors.length,
                  itemBuilder: (context, index) {
                    final doc = controller.doctors[index];
                    return _doctorCard(context, doc);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // -----------------------
  // Widgets
  // -----------------------

  Widget _serviceItem(BuildContext context, String title) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ServiceDetailPage(serviceName: title)),
      ),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 24,
            backgroundColor: DoctorController.secondaryColor,
            child: Icon(Icons.pets, color: Colors.white),
          ),
          const SizedBox(height: 4),
          Text(title,
              style: const TextStyle(
                  color: DoctorController.textColor, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _doctorCard(BuildContext context, doc) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => const DoctorDetailScreen()));
      },
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 2,
        child: ListTile(
          leading: CircleAvatar(radius: 28, backgroundImage: NetworkImage(doc.image)),
          title: Text(doc.name,
              style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: DoctorController.textColor)),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(doc.specialty,
                  style: const TextStyle(color: DoctorController.secondaryColor)),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.star,
                      color: DoctorController.primaryColor, size: 16),
                  const SizedBox(width: 4),
                  Text("${doc.rating}",
                      style: const TextStyle(color: DoctorController.textColor)),
                  const SizedBox(width: 16),
                  const Icon(Icons.location_on, color: Colors.grey, size: 16),
                  const SizedBox(width: 4),
                  Text(doc.distance,
                      style: const TextStyle(color: DoctorController.textColor)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ServiceDetailPage extends StatelessWidget {
  final String serviceName;

  const ServiceDetailPage({super.key, required this.serviceName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(serviceName),
        backgroundColor: DoctorController.primaryColor,
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Text(
          "Information about this service will be shown here.",
          style: TextStyle(fontSize: 18, color: DoctorController.textColor),
        ),
      ),
    );
  }
}
