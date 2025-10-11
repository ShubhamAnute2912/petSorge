import 'package:flutter/material.dart';
import 'package:superx/View/notificationScreen.dart';
import 'package:superx/View/petParentDashboard.dart';
import 'package:superx/View/petTrainerDetailScreen.dart';
class TrainerApp extends StatelessWidget {
  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);

  const TrainerApp({super.key});
  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      title: 'Trainer App',

      debugShowCheckedModeBanner: false,

      theme: ThemeData(

        scaffoldBackgroundColor: backgroundColor,

        primaryColor: primaryColor,

        textTheme: Theme.of(context).textTheme.apply(bodyColor: textColor),

      ),

      home: TrainerHomeScreen(),

    );

  }

}



class TrainerHomeScreen extends StatefulWidget {
  const TrainerHomeScreen({super.key});


  @override

  State<TrainerHomeScreen> createState() => _TrainerHomeScreenState();

}



class _TrainerHomeScreenState extends State<TrainerHomeScreen> {

  static const Color primaryColor = TrainerApp.primaryColor;

  static const Color secondaryColor = TrainerApp.secondaryColor;

  static const Color backgroundColor = TrainerApp.backgroundColor;

  static const Color textColor = TrainerApp.textColor;



  int _selectedIndex = 0;



  final List<Map<String, dynamic>> trainers = [

    {

      "name": "Mr. Alex Trainer",

      "specialty": "Obedience Training",

      "rating": 4.7,

      "distance": "1.2 km",

      "image": "https://via.placeholder.com/150"

    },

    {

      "name": "Ms. Rachel Groom",

      "specialty": "Agility Training",

      "rating": 4.9,

      "distance": "0.8 km",

      "image": "https://via.placeholder.com/150"

    },

  ];



  void _onSearch(String query) {

    print("Search: $query");

  }



  void _onServiceTap(String serviceName) {

    print("Tapped service: $serviceName");

  }



  void _onTrainerTap(String trainerName) {

    print("Tapped trainer: $trainerName");

  }



  void _onBottomNavTap(int index) {

    setState(() => _selectedIndex = index);

  }



  @override

  Widget build(BuildContext context) {

    return Scaffold(

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onBottomNavTap,
        selectedItemColor: primaryColor,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(
            icon: IconButton(icon: Icon(Icons.home_filled),onPressed: (){Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context){return PetParentHomeScreen();}));},),
            label: 'Home',
          ),
          BottomNavigationBarItem(

            icon: Icon(Icons.search_rounded),

            label: 'Search',

          ),

          BottomNavigationBarItem(

            icon: IconButton(icon: Icon(Icons.notifications_rounded),onPressed: (){Navigator.of(context).push(MaterialPageRoute(builder: (context){return NotificationScreen(userType: 'doctor',);}));},),

            label: 'Notifications',

          ),

          BottomNavigationBarItem(

            icon: Icon(Icons.person_rounded),

            label: 'Profile',

          ),

        ],

      ),

      body: SafeArea(

        child: _getSelectedTab(),

      ),

    );

  }



  // Switch between tabs

  Widget _getSelectedTab() {

    switch (_selectedIndex) {

      case 0:

        return _buildHomeTab();

      case 1:

        return Center(child: Text("Search Screen", style: TextStyle(color: textColor, fontSize: 18)));

      case 2:

        return Center(child: Text("Notifications Screen", style: TextStyle(color: textColor, fontSize: 18)));

      case 3:

        return Center(child: Text("Profile Screen", style: TextStyle(color: textColor, fontSize: 18)));

      default:

        return _buildHomeTab();

    }

  }



  // Home Tab Layout

  Widget _buildHomeTab() {

    return Padding(

      padding: EdgeInsets.all(16),

      child: Column(

        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          // Location Text (No icon)

         // Text("London, UK", style: TextStyle(fontSize: 16, color: textColor)),

          SizedBox(height: 16),



          // Banner

          Container(

            padding: EdgeInsets.all(16),

            decoration: BoxDecoration(

              color: primaryColor,

              borderRadius: BorderRadius.circular(12),

            ),

            child: Row(

              children: [

                Expanded(

                  child: Text(

                    "Find the Best Trainer for Your Pet!",

                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white),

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



          // Trainer Services Title

          Row(

            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [

              Text("Trainer Services", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: textColor)),

              GestureDetector(

                onTap: () => print("See All Trainers tapped"),

                child: Text("See All", style: TextStyle(color: primaryColor)),

              ),

            ],

          ),

          SizedBox(height: 8),



          // Services Row

          Row(

            mainAxisAlignment: MainAxisAlignment.spaceAround,

            children: [

              _serviceItem("Obedience"),

              _serviceItem("Agility"),

              _serviceItem("Puppy Care"),

              _serviceItem("Behavior"),

            ],

          ),

          SizedBox(height: 16),



          // Top Rated Trainers Title

          Text("Top Rated Trainers", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: textColor)),

          SizedBox(height: 8),



          // Trainer Cards List

          Expanded(

            child: ListView.builder(

              itemCount: trainers.length,

              itemBuilder: (context, index) {

                final trainer = trainers[index];

                return 
                   _trainerCard(
                  
                    name: trainer['name'],
                  
                    specialty: trainer['specialty'],
                  
                    rating: trainer['rating'],
                  
                    distance: trainer['distance'],
                  
                    image: trainer['image'],
                  
                  
                );

              },

            ),

          ),

        ],

      ),

    );

  }



  // Service Item Widget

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

          Text(title, style: TextStyle(fontSize: 12, color: textColor)),

        ],

      ),

    );

  }



  // Trainer Card Widget

  Widget _trainerCard({

    required String name,

    required String specialty,

    required double rating,

    required String distance,

    required String image,

  }) {

    return GestureDetector(

      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(builder: (context){return TrainerDetailScreen();}));
      },

      child: Card(

        margin: EdgeInsets.symmetric(vertical: 8),

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),

        elevation: 2,

        child: ListTile(

          leading: CircleAvatar(

            radius: 28,

            backgroundImage: NetworkImage(image),

          ),

          title: Text(name, style: TextStyle(fontWeight: FontWeight.bold, color: textColor)),

          subtitle: Column(

            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Text(specialty, style: TextStyle(color: secondaryColor)),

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

}