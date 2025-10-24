import 'package:flutter/material.dart';
import 'package:superx/View/PetParentProfilePage_View.dart';
import 'package:superx/View/notificationScreen_View.dart';
import 'package:superx/View/petParentDashboard_View.dart';

class Services extends StatelessWidget {
  const Services({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Veterinary App',
      theme: ThemeData(
        primarySwatch: Colors.orange,
      ),
      home: ServicesScreen(),
    );
  }
}

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<ServicesScreen> {
  int _selectedIndex = 0;
  static const Color primaryColor = Color(0xFFF7B267); // Warm Apricot
  static const Color secondaryColor = Color(0xFFDAB49D); // Light Brown
  static const Color backgroundColor = Color(0xFFFFF8F0); // Soft background
  static const Color textColor = Color(0xFF3A3A3A);

  final List<Map<String, dynamic>> doctors = [
    {
      "name": "Dr. Anna Johanson",
      "specialty": "Veterinary Behavioral",
      "rating": 4.8,
      "distance": "1 km",
      "image": "https://via.placeholder.com/150",
    },
    {
      "name": "Dr. Vernon Chwe",
      "specialty": "Veterinary Surgery",
      "rating": 4.9,
      "distance": "1.5 km",
      "image": "https://via.placeholder.com/150",
    },
  ];

  void _onBottomNavTap(int index) {
    setState(() {
      _selectedIndex = index;
    });
    print("Bottom Nav Button Tapped: $index");
  }

  void _onSearch(String query) {
    print("Search submitted: $query");
  }

  void _onDoctorTap(String doctorName) {
    print("Doctor card tapped: $doctorName");
  }

  void _onServiceTap(String serviceName) {
    // Navigate to service detail screen
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ServiceDetailPage(serviceName: serviceName),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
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
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Location
              Row(
                children: [
                  Icon(Icons.location_on, color: Colors.orange),
                  SizedBox(width: 8),
                  Text("London, UK", style: TextStyle(fontSize: 16)),
                ],
              ),

              SizedBox(height: 16),

              // Banner
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.orange.shade200,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        "Lets Find Specialist Doctor for Your Pet!",
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ),
                    Icon(Icons.pets, size: 48, color: Colors.white.withOpacity(0.5)),
                  ],
                ),
              ),

              SizedBox(height: 16),

              // Search Field
              TextField(
                onSubmitted: _onSearch,
                decoration: InputDecoration(
                  hintText: "Search",
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  fillColor: Colors.white,
                  filled: true,
                ),
              ),

              SizedBox(height: 16),

              // Our Services
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Our Services", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  GestureDetector(
                    onTap: () => print("See All Services clicked"),
                    child: Text("See All", style: TextStyle(color: Colors.orange)),
                  ),
                ],
              ),

              SizedBox(height: 8),

              // Services Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _serviceItem("Vaccinations"),
                  _serviceItem("Operations"),
                  _serviceItem("Behaviorals"),
                  _serviceItem("Dentistry"),
                ],
              ),

              SizedBox(height: 16),

              // Best Specialists Nearby
              Text("Best Specialists Nearby", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              SizedBox(height: 8),

              // Doctor List using ListView.builder
              Expanded(
                child: ListView.builder(
                  itemCount: doctors.length,
                  itemBuilder: (context, index) {
                    final doc = doctors[index];
                    return _doctorCard(
                      name: doc['name'],
                      specialty: doc['specialty'],
                      rating: doc['rating'],
                      distance: doc['distance'],
                      imagePath: doc['image'],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _serviceItem(String title) {
    return GestureDetector(
      onTap: () => _onServiceTap(title),
      child: Column(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: Colors.grey.shade300,
            child: Icon(Icons.pets, color: Colors.white),
          ),
          SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(color: Colors.orange, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _doctorCard({
    required String name,
    required String specialty,
    required double rating,
    required String distance,
    required String imagePath,
  }) {
    return GestureDetector(
      onTap: () => _onDoctorTap(name),
      child: Card(
        margin: EdgeInsets.symmetric(vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: ListTile(
          leading: CircleAvatar(
            radius: 28,
            backgroundImage: NetworkImage(imagePath),
          ),
          title: Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(specialty),
              SizedBox(height: 4),
              Row(
                children: [
                  Icon(Icons.star, color: Colors.orange, size: 16),
                  SizedBox(width: 4),
                  Text("$rating"),
                  SizedBox(width: 16),
                  Icon(Icons.location_on, color: Colors.grey, size: 16),
                  SizedBox(width: 4),
                  Text(distance),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Service Detail Page
class ServiceDetailPage extends StatelessWidget {
  final String serviceName;

  const ServiceDetailPage({super.key, required this.serviceName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(serviceName)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(
          "Information about $serviceName will be shown here.",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}