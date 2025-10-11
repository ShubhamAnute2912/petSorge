import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:superx/View/LoginScreen.dart';


class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with SingleTickerProviderStateMixin {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  final List<Map<String, dynamic>> _pages = [
    {
      'color': Color.fromARGB(255, 226, 205, 135),
      'image': 'assets/new3.png',
      'title': 'Pet Accommodation',
      'subtitle':
          'Safe and comfortable boarding, daycare, and pet sitting services when you’re away from home',
     // 'label': 'Pet Sorge',
    },
    {
      'color': Color.fromARGB(255, 255, 224, 189),
      'image': 'assets/new2.png',
      'title': 'Pet Training',
      'subtitle':
          'Professional pet trainers to help with obedience, behavior modification, and training programs',
      //'label': 'Pet Sorge',
    },
    {
      'color': Color.fromARGB(255, 219, 171, 141),
      'image': 'assets/new.png',
      'title': 'Veterinary Care',
      'subtitle':
          'Connect with certified veterinarians for health checkups, vaccinations, and emergency care for your pets',
     // 'label': 'Pet Sorge',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        color: _pages[_currentIndex]['color'],
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                flex: 6,
                child: PageView.builder(
                  controller: _controller,
                  onPageChanged: (index) {
                    setState(() => _currentIndex = index);
                  },
                  itemCount: _pages.length,
                  itemBuilder: (context, index) {
                    final page = _pages[index];
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimatedOpacity(
                          opacity: _currentIndex == index ? 1 : 0,
                          duration: const Duration(milliseconds: 500),
                          child: Column(
                            children: [
                              Image.asset(page['image'], height: 460),
                              
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),

              // Bottom section (white)
              Expanded(
                flex: 4,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(24)),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(
                        _pages[_currentIndex]['title'],
                        style: const TextStyle(
                            fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        _pages[_currentIndex]['subtitle'],
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: Colors.grey.shade700, fontSize: 15),
                      ),

                      // Dot Indicator
                      SmoothPageIndicator(
                        controller: _controller,
                        count: _pages.length,
                        effect: ExpandingDotsEffect(
                          activeDotColor: _pages[_currentIndex]['color'],
                          dotColor: Colors.grey.shade300,
                          dotHeight: 8,
                          dotWidth: 8,
                          spacing: 6,
                        ),
                      ),

                      // Navigation Buttons
                      if (_currentIndex == _pages.length - 1)
                        // Get Started Button (only on last page)
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _pages[_currentIndex]['color'],
                            padding: const EdgeInsets.symmetric(
                                horizontal: 100, vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          onPressed: () {
                            
                            Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context){return PetSorgeLoginPage();}), (route)=>false,);
                           
                          },
                          child: const Text(
                            'Get Started',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        )
                      else
                        // Next Button
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            if (_currentIndex > 0)
                              TextButton(
                                onPressed: () {
                                  _controller.previousPage(
                                      duration:
                                          const Duration(milliseconds: 400),
                                      curve: Curves.easeInOut);
                                },
                                child: const Text("Prev",
                                    style: TextStyle(fontSize: 16)),
                              ),
                            TextButton(
                              onPressed: () {
                                _controller.nextPage(
                                    duration:
                                        const Duration(milliseconds: 400),
                                    curve: Curves.easeInOut);
                              },
                              child: const Text("Next",
                                  style: TextStyle(fontSize: 16)),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
