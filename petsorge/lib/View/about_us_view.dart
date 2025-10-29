import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AboutUsView extends StatelessWidget {
  const AboutUsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F0),
      appBar: AppBar(
        title: const Text(
          "About Us",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 22,
          ),
        ),
        backgroundColor: const Color(0xFFF7B267),
        elevation: 0,
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            // HEADER TITLE
            Text(
              "PetSorge 🐾",
              style: const TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.w900,
                color: Color(0xFF3A3A3A),
                letterSpacing: 1.5,
              ),
              textAlign: TextAlign.center,
            ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.3, end: 0),

            const SizedBox(height: 8),

            Text(
              "Caring Beyond Boundaries",
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w500,
                color: Colors.grey.shade700,
                fontStyle: FontStyle.italic,
              ),
            ).animate().fadeIn(duration: 900.ms, delay: 200.ms),

            const SizedBox(height: 25),

            // PROJECT STORY
            _sectionCard(
              title: "Our Story ",
              content:
                  "PetSorge is not just an app — it’s a promise of compassion. Our journey began with one goal in mind: to ensure that no pet ever feels lonely when their parents are away.\n\n"
                  "We understand how challenging it can be for pet parents to find trustworthy hands to care for their beloved companions. That’s why PetSorge creates a safe bridge between pet owners and verified accommodators who provide not only shelter but love, care, and warmth.\n\n"
                  "We’re building a community where every pet feels at home — no matter where they are. Through innovation and empathy, PetSorge brings together those who believe that pets are family.",
              icon: Icons.favorite_rounded,
            ).animate().fadeIn(duration: 1000.ms, delay: 200.ms),

            const SizedBox(height: 30),
            
            _inspirationSection(
              imagePath: 'assets/shashi_sir.jpg', // 🧩 Replace with real image path
              title: "Our Inspiration 💡",
              content:
                  "Every great idea needs a guiding light — and for us, that light has been *Shashi Sir*. His mentorship, vision, and constant encouragement gave us the courage to turn PetSorge from a dream into reality.\n\n"
                  "His unwavering belief that technology can be a force of kindness continues to inspire us to innovate with empathy and purpose every single day.",
            ).animate().fadeIn(duration: 1000.ms, delay: 400.ms),

            const SizedBox(height: 35),

            // TEAM SECTION
            const Text(
              "Meet Our Team 💕",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF3A3A3A),
              ),
            ).animate().fadeIn(duration: 900.ms),

            const SizedBox(height: 18),

            Column(
              children: [
                _teamTile("Riddhi Mali", "Developer", "assets/riddhi_profile.jpg"),
                _teamTile("Siddhi Mali", "Developer", "assets/siddhi_profile.jpg"),
                _teamTile("Shubham Anute", "Developer", "assets/placeholder_pet.png"),
                // _teamTile("You", "Project Coordinator / Developer", "assets/placeholder_pet.png"),
              ],
            ),

            const SizedBox(height: 45),

            Text(
              "🐾 Crafted with Love by Team PetSorge",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade700,
                fontStyle: FontStyle.italic,
              ),
            ).animate().fadeIn(duration: 1000.ms, delay: 500.ms),
          ],
        ),
      ),
    );
  }

  // --- REUSABLE SECTION CARD ---
  static Widget _sectionCard({
    required String title,
    required String content,
    required IconData icon,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFFF1E0),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.withOpacity(0.15),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: const Color(0xFFF7B267), size: 28),
              const SizedBox(width: 10),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                  color: Color(0xFF3A3A3A),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            content,
            textAlign: TextAlign.justify,
            style: const TextStyle(
              fontSize: 15.5,
              height: 1.6,
              color: Color(0xFF3A3A3A),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // --- INSPIRATION SECTION WITH IMAGE ---
  static Widget _inspirationSection({
    required String imagePath,
    required String title,
    required String content,
  }) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFF7B267), Color(0xFFDAB49D)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundImage: AssetImage(imagePath),
            backgroundColor: Colors.white,
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            content,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 15.5,
              color: Colors.white,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  // --- TEAM TILE ---
  static Widget _teamTile(String name, String role, String imagePath) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFF7B267).withOpacity(0.4)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        leading: CircleAvatar(
          radius: 26,
          backgroundColor: const Color(0xFFF7B267),
          backgroundImage: AssetImage(imagePath),
        ),
        title: Text(
          name,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            color: Color(0xFF3A3A3A),
          ),
        ),
        subtitle: Text(
          role,
          style: const TextStyle(
            color: Color(0xFFDAB49D),
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    ).animate().fadeIn(duration: 800.ms).slideX(begin: 0.15, end: 0);
  }
}
