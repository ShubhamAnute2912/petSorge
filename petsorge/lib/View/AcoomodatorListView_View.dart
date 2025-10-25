import 'package:flutter/material.dart';
import 'package:superx/View/PetParentProfilePage_View.dart';
import 'package:superx/View/notificationScreen_View.dart';
import 'package:superx/View/petParentDashboard_View.dart';

void main() => runApp(AccommodatorApp());

class AccommodatorApp extends StatelessWidget {
  static const Color primaryColor = Color(0xFFF7B267); // Warm Apricot
  static const Color backgroundColor = Color(0xFFFFF8F0); // Soft background

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pet Stay Services',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: primaryColor,
        scaffoldBackgroundColor: backgroundColor,
        appBarTheme: AppBarTheme(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
        ),
      ),
      home: AccommodatorHomeScreen(),
    );
  }
}

class AccommodatorHomeScreen extends StatefulWidget {
  @override
  State<AccommodatorHomeScreen> createState() => _AccommodatorHomeScreenState();
}

class _AccommodatorHomeScreenState extends State<AccommodatorHomeScreen> {
  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);

  int _selectedIndex = 0;

  final List<Map<String, dynamic>> accommodators = [
    {
      "name": "Happy Paws Hotel",
      "type": "Pet Boarding",
      "rating": 4.7,
      "distance": "2 km",
      "image": "https://via.placeholder.com/150",
    },
    {
      "name": "Furry Stay Inn", 
      "type": "Daycare & Boarding",
      "rating": 4.9,
      "distance": "2.5 km",
      "image": "https://via.placeholder.com/150",
    },
    {
      "name": "Cozy Kennels",
      "type": "Overnight Pet Stay",
      "rating": 4.6,
      "distance": "3.1 km",
      "image": "https://via.placeholder.com/150",
    },
  ];

  void _onBottomNavTap(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _onSearch(String query) {
    print("Search submitted: $query");
  }

  void _onAccommodatorTap(String name, String type) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AccommodatorDetailPage(name: name, type: type),
      ),
    );
  }

  // Widget _buildSelectedScreen() {
  //   switch (_selectedIndex) {
  //     case 0:
  //       return _buildHomeTab();
  //     case 1:
  //       return _placeholderTab("Search");
  //     case 2:
  //       return _placeholderTab("Notifications");
  //     case 3:
  //       return _placeholderTab("Profile");
  //     default:
  //       return _buildHomeTab();
  //   }
  // }

  Widget _placeholderTab(String title) {
    return Center(
      child: Text(
        "$title Screen",
        style: TextStyle(fontSize: 20, color: textColor),
      ),
    );
  }

  Widget _buildHomeTab() {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 16),

          // Banner
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.8),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    "Find the Best Temporary Stay for Your Pet!",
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
              hintText: "Search for pet stay services...",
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

          // Header
          Text("Nearby Accommodators", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: textColor)),
          SizedBox(height: 8),

          // List of accommodators
          Expanded(
            child: ListView.builder(
              itemCount: accommodators.length,
              itemBuilder: (context, index) {
                final acc = accommodators[index];
                return _accommodatorCard(
                  name: acc['name'],
                  type: acc['type'],
                  rating: acc['rating'],
                  distance: acc['distance'],
                  imagePath: acc['image'],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _accommodatorCard({
    required String name,
    required String type,
    required double rating,
    required String distance,
    required String imagePath,
  }) {
    return GestureDetector(
      onTap: () => _onAccommodatorTap(name, type),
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
              Text(type, style: TextStyle(color: secondaryColor)),
              SizedBox(height: 4),
              Row(
                children: [
                  Icon(Icons.star, color: primaryColor, size: 16),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onBottomNavTap,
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
      //body: SafeArea(),
    );
  }
}

class AccommodatorDetailPage extends StatelessWidget {
  final String name;
  final String type;

  const AccommodatorDetailPage({required this.name, required this.type});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        backgroundColor: _AccommodatorHomeScreenState.primaryColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(
          "$name offers $type services for pets.\n\nMore detailed information will be shown here.",
          style: TextStyle(fontSize: 18, color: _AccommodatorHomeScreenState.textColor),
        ),
      ),
    );
  }
}