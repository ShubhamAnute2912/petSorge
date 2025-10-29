import 'dart:async';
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

// --- Color Constants for re-use and clarity ---
class AppColors {
  static const Color primaryColor = Color(0xFFF7B267); // Warm Orange
  static const Color secondaryColor = Color(0xFFDAB49D); // Muted Pink/Beige
  static const Color backgroundColor = Color(0xFFFFF8F0); // Very Light Cream
  static const Color backBottomColor = Color(0xFFFFEBD2); // Lighter Cream for NavBar
  static const Color lightServiceColor = Color(0xFFFFF1E0); // Lightest Cream for search/service cards
  static const Color textColor = Color(0xFF3A3A3A); // Dark Grey/Black
}

class PetParentHomeScreen extends StatefulWidget {
  const PetParentHomeScreen({super.key});

  @override
  State<PetParentHomeScreen> createState() => _PetParentHomeScreenState();
}

class _PetParentHomeScreenState extends State<PetParentHomeScreen> {
  String? parentName;
  bool loading = true;
  // Initialize ParentData controller
  ParentData parentData = ParentData();

  @override
  void initState() {
    super.initState();
    // Load data only when the widget is created
    loadParentName();
  }

  Future<void> loadParentName() async {
    // Slight delay for visible loading on fast devices
    await Future.delayed(const Duration(milliseconds: 300));
    parentName = await parentData.getParentName();
    setState(() {
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Show a loading screen until parentName is fetched
    if (loading) {
      return const Scaffold(
        backgroundColor: AppColors.backgroundColor,
        body: Center(child: CircularProgressIndicator(color: AppColors.primaryColor)),
      );
    }

    // Wrap entire dashboard in Provider so controller is available
    return ChangeNotifierProvider(
      create: (_) => AccommodatorListController()..fetchAccommodators(),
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

  // Carousel state
  final PageController _pageController = PageController(viewportFraction: 0.78);
  int _currentPage = 0;
  Timer? _carouselTimer;

  // The screens corresponding to the bottom navigation bar items
  final List<Widget> _widgetOptions = <Widget>[
    Container(), // Home placeholder
    const SearchScreen(),
    const ParentNotificationScreen(),
    const PetParentProfilePage(),
  ];

  void _onItemTapped(int index) {
    if (index != _selectedIndex) {
      if (index == 0) {
        setState(() {
          _selectedIndex = index;
        });
      } else {
        Navigator.of(context).push(MaterialPageRoute(builder: (context) => _widgetOptions[index]))
        .then((_) {
          // when we come back, keep home selected
          setState(() {
            _selectedIndex = 0;
          });
        });
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _startAutoSlide();
  }

  void _startAutoSlide() {
    _carouselTimer?.cancel();
    // Auto-slide every 2 seconds
    _carouselTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (_pageController.hasClients) {
        final double pageDouble = _pageController.page ?? _currentPage.toDouble();
        final int nextPage = ((pageDouble.round() + 1) % 4);
        _pageController.animateToPage(nextPage,
            duration: const Duration(milliseconds: 800), curve: Curves.easeInOut)
        .then((_) {
          if (mounted) {
            setState(() {
              _currentPage = nextPage;
            });
          }
        }).catchError((_) {});
      }
    });
  }

  @override
  void dispose() {
    _carouselTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<AccommodatorListController>(context);

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: GestureDetector(
          onTap: () {
            Navigator.of(context).push(MaterialPageRoute(builder: (context) => const PetParentProfilePage()));
          },
          child: Row(
            children: [
              IconButton(
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (context) => const PetParentProfilePage()));
                },
                icon: const Icon(Icons.person),
                color: AppColors.primaryColor,
                iconSize: 32,
              )
              .animate().slideX(begin: -0.5, end: 0, duration: 400.ms).fadeIn(duration: 400.ms),
              const SizedBox(width: 12),
              Text(
                widget.parentName == null ? "Welcome!" : "Welcome, ${widget.parentName!.split(' ').first}!",
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 22,
                  color: AppColors.textColor,
                ),
              ).animate().fadeIn(duration: 600.ms, delay: 100.ms).slideX(begin: -0.2, end: 0, duration: 600.ms),
            ],
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (context) => const ParentNotificationScreen()));
            },
            icon: const Icon(Icons.notifications_none_rounded, color: AppColors.textColor, size: 28)
                .animate(onPlay: (controller) => controller.repeat())
                .shake(duration: 4000.ms, hz: 0.3, rotation: 0.03)
                .scale(begin: const Offset(1.0, 1.0), end: const Offset(1.03, 1.03), duration: 200.ms)
                .then(delay: 100.ms)
                .scale(begin: const Offset(1.03, 1.03), end: const Offset(1.0, 1.0), duration: 200.ms),
          ),
          const SizedBox(width: 8),
        ],
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderBanner().animate().fadeIn(duration: 800.ms).slideY(begin: 0.1, end: 0),
            const SizedBox(height: 20),

            GestureDetector(
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SearchScreen())),
              child: Hero(
                tag: 'searchBar',
                child: AbsorbPointer(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Search for services or people...",
                      prefixIcon: const Icon(Icons.search, color: AppColors.secondaryColor),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 14),
                      fillColor: AppColors.lightServiceColor,
                      filled: true,
                    ),
                  ).animate().fadeIn(duration: 800.ms, delay: 200.ms).slideY(begin: 0.1, end: 0),
                ),
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Our Premium Services",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textColor),
            ).animate().fadeIn(duration: 800.ms, delay: 300.ms).slideX(begin: -0.1, end: 0),

            const SizedBox(height: 15),

            SizedBox(
              height: 180,
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemCount: 4,
                itemBuilder: (context, index) {
                  final services = [
                    {
                      "title": "Temporary Stay",
                      "icon": Icons.home_filled,
                      "color": const Color.fromARGB(255, 251, 195, 136),
                      "subtitle": "Find trusted temporary stays near you",
                      "onTap": () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => AccommodatorViewApp())),
                    },
                    {
                      "title": "Trainers",
                      "icon": Icons.sports_handball_rounded,
                      "color": Color.fromARGB(255, 251, 195, 136),
                      "subtitle": "Find certified trainers to help your pet",
                      "onTap": () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => TrainerViewApp())),
                    },
                    {
                      "title": "Find Doctors",
                      "icon": Icons.local_hospital_rounded,
                      "color": Color.fromARGB(255, 251, 195, 136),
                      "subtitle": "Connect with licensed veterinarians nearby",
                      "onTap": () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => DoctorViewApp())),
                    },
                    {
                      "title": "AI Health Assistant",
                      "icon": Icons.smart_toy_rounded,
                      "color": Color.fromARGB(255, 251, 195, 136),
                      "subtitle": "AI assistant for quick pet health guidance",
                      "onTap": () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => PetChatScreen())),
                    },
                  ];

                  final bool isFocused = index == _currentPage;

                  return AnimatedBuilder(
                    animation: _pageController,
                    builder: (context, child) {
                      double value;
                      if (_pageController.position.hasContentDimensions) {
                        final page = (_pageController.page ?? _pageController.initialPage).toDouble();
                        final diff = (page - index).abs().clamp(0.0, 1.0);
                        value = 1 - (0.12 * diff);
                      } else {
                        value = isFocused ? 1.0 : 0.88;
                      }

                      final double sideOpacity = isFocused ? 1.0 : 0.15;

                      return Transform.scale(
                        scale: value,
                        child: Opacity(
                          opacity: sideOpacity,
                          child: _ServiceCard(
                            title: services[index]["title"] as String,
                            icon: services[index]["icon"] as IconData,
                            color: services[index]["color"] as Color,
                            subtitle: services[index]["subtitle"] as String,
                            isFocused: isFocused,
                            onTap: services[index]["onTap"] as VoidCallback,
                            delay: index * 200,
                          )
                          .animate(
                            onPlay: (animController) {
                              if (isFocused) {
                                animController.repeat(reverse: true);
                              } else {
                                animController.stop();
                              }
                            },
                          )
                          .scale(begin: const Offset(0.99, 0.99), end: const Offset(1.02, 1.02), duration: 2500.ms, curve: Curves.easeInOut)
                          .shimmer(duration: 1800.ms, delay: 900.ms, color: Colors.white.withOpacity(0.06)),
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Top Rated Accommodators Near You 📍",
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textColor),
            ).animate().fadeIn(duration: 800.ms, delay: 400.ms).slideX(begin: -0.1, end: 0),

            const SizedBox(height: 15),

            // ✅ Only 3 accommodators will be shown now
            controller.isLoading
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(20.0),
                      child: CircularProgressIndicator(color: AppColors.primaryColor),
                    ),
                  )
                : controller.accommodators.isEmpty
                    ? const Center(
                        child: Padding(
                          padding: EdgeInsets.all(20.0),
                          child: Text(
                            "No accommodators found right now. Check back later!",
                            textAlign: TextAlign.center,
                            style: TextStyle(color: AppColors.secondaryColor, fontSize: 16),
                          ),
                        ),
                      )
                    : ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        // 👇 Show only first 3 accommodators
                        itemCount: controller.accommodators.length > 3 ? 3 : controller.accommodators.length,
                        itemBuilder: (context, index) {
                          final acc = controller.accommodators[index];
                          return _accommodatorCard(context, acc)
                              .animate()
                              .fadeIn(duration: 800.ms, delay: (600 + index * 100).ms)
                              .slideY(begin: 0.2, end: 0, curve: Curves.easeOut);
                        },
                      ),
          ],
        ),
      ),

      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryColor.withOpacity(0.2),
              blurRadius: 10,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
          child: BottomNavigationBar(
            backgroundColor: AppColors.backBottomColor,
            type: BottomNavigationBarType.fixed,
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
            selectedItemColor: AppColors.primaryColor,
            unselectedItemColor: AppColors.textColor.withOpacity(0.6),
            selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            unselectedLabelStyle: const TextStyle(fontSize: 11),
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
              BottomNavigationBarItem(icon: Icon(Icons.search_rounded), label: 'Search'),
              BottomNavigationBarItem(icon: Icon(Icons.notifications_none_rounded), label: 'Notifications'),
              BottomNavigationBarItem(icon: Icon(Icons.person_2_outlined), label: 'Profile'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderBanner() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primaryColor.withOpacity(0.15),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: AppColors.primaryColor.withOpacity(0.3), width: 1.5),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              "Your pet's perfect temporary stay is just a tap away!",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textColor.withOpacity(0.9), height: 1.3),
            ),
          ),
          const SizedBox(width: 15),
          Animate(
            onPlay: (controller) => controller.repeat(reverse: true),
            effects: [
              MoveEffect(begin: const Offset(0, -6), end: const Offset(0, 0), duration: 1200.ms, curve: Curves.easeInOut),
            ],
            child: Image.asset('assets/pet_care.png', height: 80, fit: BoxFit.contain),
          ),
        ],
      ),
    );
  }

  Widget _ServiceCard({
    required String title,
    required IconData icon,
    required Color color,
    required String subtitle,
    required VoidCallback onTap,
    required bool isFocused,
    required int delay,
  }) {
    // Focused card: use the service color as background and white text.
    // Unfocused: use a dark neutral background so side cards are barely visible.
    final BoxDecoration focusedDecoration = BoxDecoration(
      gradient: LinearGradient(
        colors: [color, color.withOpacity(0.85)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(18),
      boxShadow: [BoxShadow(color: color.withOpacity(0.22), blurRadius: 12, offset: const Offset(0, 8))],
    );

    final BoxDecoration unfocusedDecoration = BoxDecoration(
      color: Colors.grey.shade900,
      borderRadius: BorderRadius.circular(18),
      boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 6, offset: const Offset(0, 6))],
    );

    final textColor = isFocused ? Colors.white : Colors.white70;
    final subtitleColor = isFocused ? Colors.white70 : Colors.white54;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 220, // wider to make carousel feel cinematic
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(16),
        decoration: isFocused ? focusedDecoration : unfocusedDecoration,
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, size: 36, color: isFocused ? Colors.white : color),
            ).animate().scale(begin: const Offset(0.95, 0.95), end: const Offset(1.0, 1.0), duration: 500.ms),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: textColor)),
                  const SizedBox(height: 8),
                  Text(subtitle, style: TextStyle(fontSize: 13, color: subtitleColor)),
                ],
              ),
            ),
          ],
        ),
      ).animate().fadeIn(duration: 700.ms, delay: (200 + delay).ms).slideX(begin: 0.08, end: 0, curve: Curves.easeOut),
    );
  }

  Widget _accommodatorCard(BuildContext context, fetchAccommodatorList acc) {
  ImageProvider imageProvider = acc.imageUrl.isNotEmpty
      ? NetworkImage(acc.imageUrl)
      : const AssetImage("assets/placeholder_pet.png");

  return GestureDetector(
    onTap: () => Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AccommodatorDetailScreen(accommodator: acc),
      ),
    ),
    child: Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Image
            CircleAvatar(
              radius: 32,
              backgroundImage: imageProvider,
              backgroundColor: AppColors.backBottomColor,
            ).animate().flip(duration: 600.ms, curve: Curves.easeOut),

            const SizedBox(width: 15),

            // Text Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name + Verified
                  Row(
                    children: [                      
                         Text(
                          acc.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 18,
                            color: AppColors.textColor,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis, // ✅ name truncation
                        ),                      
                      const SizedBox(width: 6),
                      if (acc.isVerified)
                        const Icon(
                          Icons.verified_rounded,
                          color: Colors.lightBlue,
                          size: 18,
                        ).animate().slideY(begin: 1, end: 0).fadeIn(),
                    ],
                  ),

                  const SizedBox(height: 4),

                  // Type (or short description)
                  Text(
                    acc.type,
                    style: const TextStyle(
                      color: AppColors.secondaryColor,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 3, // ✅ limits to 2 lines
                    overflow: TextOverflow.ellipsis, // ✅ adds “...”
                  ),

                  const SizedBox(height: 8),

                  // Rating and Distance Row
                  Row(
                    children: [
                      const Icon(Icons.star_rounded,
                          color: AppColors.primaryColor, size: 18),
                      const SizedBox(width: 6),
                      Text(
                        "${acc.rating}",
                        style: const TextStyle(
                          color: AppColors.textColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 16),
                      const Icon(Icons.location_on_rounded,
                          color: Colors.grey, size: 18),
                      const SizedBox(width: 4),
                      Text(
                        "${acc.distance} km",
                        style: const TextStyle(
                          color: AppColors.textColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward_ios_rounded,
                color: AppColors.secondaryColor, size: 18),
          ],
        ),
      ),
    ),
  );
}


}
