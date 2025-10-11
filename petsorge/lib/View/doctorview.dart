import 'package:flutter/material.dart';
import 'package:superx/View/doctorDetailScree.dart';

void main() => runApp(Doctorview());

class Doctorview extends StatelessWidget {
  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);

  const Doctorview({super.key}); // Soft background

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Veterinary App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: primaryColor,
        scaffoldBackgroundColor: backgroundColor,
        appBarTheme: AppBarTheme(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
        ),
      ),
      home: Multi_Doctor(),
    );
  }
}

class Multi_Doctor extends StatefulWidget {
  const Multi_Doctor({super.key});

  @override
  State<Multi_Doctor> createState() => _MultiDoctor();
}

class _MultiDoctor extends State<Multi_Doctor> {
  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);

  int _selectedIndex = 0;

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
      backgroundColor: backgroundColor,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: secondaryColor,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search_rounded),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_rounded),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_rounded),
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
                  Icon(Icons.location_on, color: secondaryColor),
                  SizedBox(width: 8),
                  Text("London, UK", style: TextStyle(fontSize: 16, color: textColor)),
                ],
              ),

              SizedBox(height: 16),

              // Banner
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: secondaryColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        "Let's Find a Specialist Doctor for Your Pet!",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: textColor,
                        ),
                      ),
                    ),
                    Icon(Icons.pets, size: 48, color: Colors.white.withOpacity(0.6)),
                  ],
                ),
              ),

              SizedBox(height: 16),

              // Search Field
              TextField(
                onSubmitted: _onSearch,
                decoration: InputDecoration(
                  hintText: "Search",
                  hintStyle: TextStyle(color: Colors.grey),
                  prefixIcon: Icon(Icons.search, color: secondaryColor),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              SizedBox(height: 16),

              // Our Services
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Our Services", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: textColor)),
                  GestureDetector(
                    onTap: () => print("See All Services clicked"),
                    child: Text("See All", style: TextStyle(color: secondaryColor)),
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

              Text("Best Specialists Nearby", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: textColor)),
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
            backgroundColor: secondaryColor,
            child: Icon(Icons.pets, color: Colors.white),
          ),
          SizedBox(height: 4),
          Text(title, style: TextStyle(color: textColor, fontSize: 12)),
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
      onTap: (){Navigator.of(context).push(MaterialPageRoute(builder: (context){return DoctorDetailScreen();}));},
      child: Card(
        margin: EdgeInsets.symmetric(vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 2,
        child: ListTile(
          leading: CircleAvatar(
            radius: 28,
            backgroundImage: NetworkImage(imagePath),
          ),
          title: Text(name, style: TextStyle(fontWeight: FontWeight.bold, color: textColor)),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(specialty, style: TextStyle(color: secondaryColor)),
              SizedBox(height: 4),
              Row(
                children: [
                  Icon(Icons.star, color: secondaryColor, size: 16),
                  SizedBox(width: 4),
                  Text("$rating", style: TextStyle(color: textColor)),
                  SizedBox(width: 16),
                  Icon(Icons.location_on, color: Colors.grey, size: 16),
                  SizedBox(width: 4),
                  Text(distance, style: TextStyle(color: textColor)),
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
        backgroundColor: _MultiDoctor.secondaryColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(
          "Information about $serviceName will be shown here.",
          style: TextStyle(fontSize: 18, color: _MultiDoctor.textColor),
        ),
      ),
    );
  }
}