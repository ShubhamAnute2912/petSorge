import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart'; // ✅ added
import 'package:provider/provider.dart';
import 'package:superx/Controller/accommodator_list_controller.dart';
import 'package:superx/Controller/petParentDashboard_Controller.dart';
import 'package:superx/Model/fetchAccommodatorList.dart';
import 'package:superx/View/PetParentProfilePage_View.dart';
import 'package:superx/View/SignUpScreen_Part1_View.dart';
import 'package:superx/View/accommodator_detail_screen.dart';
import 'package:superx/View/accommodator_list_view.dart';
import 'package:superx/View/chatHealthAssistant_view.dart';
import 'package:superx/View/doctorDetailScreen_View.dart';
import 'package:superx/View/doctorview_View.dart';
import 'package:superx/View/notificationScreen_View.dart';
import 'package:superx/View/parentNotification_view.dart';
import 'package:superx/View/searchScreen_View.dart';
import 'package:superx/View/trainerview_View.dart';
import 'package:superx/View/vaccineTracker_view.dart';

class PetParentHomeScreen extends StatefulWidget {
  const PetParentHomeScreen({super.key});

  @override
  State<PetParentHomeScreen> createState() => _PetParentHomeScreenState();
}

class _PetParentHomeScreenState extends State<PetParentHomeScreen> {
  String? parentName;
bool loading = true;

@override
void initState() {
  super.initState();
  loadParentName();
}
ParentData parentData=ParentData();
Future<void> loadParentName() async {
  parentName = await parentData. getParentName();
  setState(() {
    loading = false;
  });
}

  @override
  Widget build(BuildContext context) {
    // Wrap entire dashboard in Provider so controller is available
    return ChangeNotifierProvider(
      create: (_) => AccommodatorListController(),
      child: _PetParentHomeContent(parentName: parentName),
    );
  }
}

class _PetParentHomeContent extends StatefulWidget {
   final String? parentName;
  const _PetParentHomeContent({this.parentName});

  @override
  State<_PetParentHomeContent> createState() => _PetParentHomeContentState();
}

class _PetParentHomeContentState extends State<_PetParentHomeContent> {
  int _selectedIndex = 0;

  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color backBottomColor = Color(0xFFFFEBD2);
  static const Color textColor = Color(0xFF3A3A3A);
  _PetParentHomeScreenState parentHomeScreenState=_PetParentHomeScreenState();
  String? name;
  Future<void>getName()async{
   name=await parentHomeScreenState.parentName;
  }

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<AccommodatorListController>(context);

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        // automaticallyImplyLeading: false,
        // title: const Text(
        //   "Welcome back,",
        //   style: TextStyle(
        //     fontWeight: FontWeight.w600,
        //     fontSize: 20,
        //     color: textColor,
        //   ),
        // ),
        // backgroundColor: Colors.transparent,
        // elevation: 0,
        // centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header banner
            Text("Welcome Back, "+"$name"),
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
                  Image.asset('assets/pet_care.png', height: 70),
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
                // TextButton(
                //   onPressed: () {},
                //   style: TextButton.styleFrom(foregroundColor: primaryColor),
                //   child: const Text("See All"),
                // ),
              ],
            ),

            const SizedBox(height: 10),
            FloatingActionButton(onPressed: (){
              Navigator.of(context).push(MaterialPageRoute(builder: (context)=>VaccinationTracker(petId: "RFFPDRtdhdkLW5RPvnld",)));
            }),

            SizedBox(
              height: 110,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  GestureDetector(
                    child: _serviceCard("Temporary Stay", Icons.home_filled).animate()
.fadeIn(duration: const Duration(milliseconds: 800))
.slideY(begin: 0.3, end: 0, curve: Curves.easeOut)
.scale(begin: const Offset(0.95, 0.95), end: const Offset(1, 1), duration: const Duration(milliseconds: 400))
.then(delay: Duration(milliseconds: 100)),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => AccommodatorViewApp()),
                      );
                    },
                  ),
                  GestureDetector(
                    child: _serviceCard("Trainers", Icons.pets).animate()
.fadeIn(duration: const Duration(milliseconds: 800))
.slideY(begin: 0.3, end: 0, curve: Curves.easeOut)
.scale(begin: const Offset(0.95, 0.95), end: const Offset(1, 1), duration: const Duration(milliseconds: 400))
.then(delay: Duration(milliseconds: 100)),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => TrainerViewApp()),
                      );
                    },
                  ),
                  GestureDetector(
                    child: _serviceCard("Find Doctors", Icons.local_hospital).animate()
.fadeIn(duration: const Duration(milliseconds: 800))
.slideY(begin: 0.3, end: 0, curve: Curves.easeOut)
.scale(begin: const Offset(0.95, 0.95), end: const Offset(1, 1), duration: const Duration(milliseconds: 400))
.then(delay: Duration(milliseconds: 100)),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => DoctorViewApp()),
                      );
                    },
                  ),
                  GestureDetector(
                    child: _serviceCard("Health Monitoring", Icons.monitor_heart).animate()
.fadeIn(duration: const Duration(milliseconds: 800))
.slideY(begin: 0.3, end: 0, curve: Curves.easeOut)
.scale(begin: const Offset(0.95, 0.95), end: const Offset(1, 1), duration: const Duration(milliseconds: 400))
.then(delay: Duration(milliseconds: 100)),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => PetChatScreen()),
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Best Rated \nAccommodators Nearby",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            ),

            const SizedBox(height: 12),

            // ✅ Animated ListView
            controller.isLoading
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
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: controller.accommodators.length,
                        itemBuilder: (context, index) {
                          final acc = controller.accommodators[index];
                          return _accommodatorCard(context, acc)
                              .animate()
.fadeIn(duration: const Duration(milliseconds: 800))
.slideY(begin: 0.3, end: 0, curve: Curves.easeOut)
.scale(begin: const Offset(0.95, 0.95), end: const Offset(1, 1), duration: const Duration(milliseconds: 400))
.then(delay: Duration(milliseconds: 100 * index));

                        },
                      ),
          ],
        ),
      ),

      // ✅ Bottom Navigation Bar with shadow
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
          backgroundColor: backBottomColor,
          type: BottomNavigationBarType.fixed,
          currentIndex: _selectedIndex,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          selectedItemColor: primaryColor,
          unselectedItemColor: Colors.grey,
          items: [
            BottomNavigationBarItem(
              icon: IconButton(
                  icon: const Icon(Icons.home_filled),
                  onPressed: () {
  }),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: IconButton(
                  icon: const Icon(Icons.search_rounded), onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) =>  SearchScreen()));
                  }),
              label: 'Search',
            ),
            BottomNavigationBarItem(
              icon: IconButton(
                  icon: const Icon(Icons.notifications_rounded),
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) =>
                            const ParentNotificationScreen()));
                  }),
              label: 'Notifications',
            ),
            BottomNavigationBarItem(
              icon: IconButton(
                  icon: const Icon(Icons.person_rounded),
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) => const PetParentProfilePage()));
                  }),
              label: 'Profile',
            ),
          ],
        ),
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
              (acc.isVerified)
                  ? const Icon(Icons.verified_rounded,
                      color: Colors.blue, size: 17)
                  : const SizedBox.shrink(),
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
