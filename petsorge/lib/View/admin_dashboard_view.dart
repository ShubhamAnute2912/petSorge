import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:superx/Controller/admin_controller.dart';
import 'package:superx/View/admin_Doctor_View.dart';
import 'package:superx/View/admin_accomodatorView.dart';
import 'package:superx/View/admin_prtParent_view.dart';
import 'package:superx/View/admin_setting.dart';
import 'package:superx/View/admin_trainerView.dart';
import 'package:fl_chart/fl_chart.dart';

class AdminWebDashboard extends StatelessWidget {
  const AdminWebDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AdminController(),
      child: const _AdminDashboardBody(),
    );
  }
}

// ------------------ MAIN BODY ------------------
class _AdminDashboardBody extends StatelessWidget {
  const _AdminDashboardBody();

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<AdminController>(context);
    controller.fetchAllCounts();
    final isDark = controller.isDarkMode;

    final bgColor = isDark ? const Color(0xFF1E1E1E) : const Color(0xFFF8F9FA);
    final textColor = isDark ? Colors.white : Colors.black87;

    return Scaffold(
      backgroundColor: bgColor,
      body: Row(
        children: [
          _Sidebar(controller: controller, textColor: textColor),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _MainContent(controller: controller),
            ),
          ),
        ],
      ),
    );
  }
}

// ------------------ SIDEBAR ------------------
class _Sidebar extends StatefulWidget {
  final AdminController controller;
  final Color textColor;
  const _Sidebar({required this.controller, required this.textColor});

  @override
  State<_Sidebar> createState() => _SidebarState();
}

class _SidebarState extends State<_Sidebar> {
  int hoveredIndex = -1;

  Widget _navItem(IconData icon, String title, int index) {
    final controller = widget.controller;
    final selected = controller.selectedTabIndex == index;
    final isHovered = hoveredIndex == index;

    final bgColor = selected
        ? Colors.orange.withOpacity(0.15)
        : isHovered
            ? Colors.orange.withOpacity(0.07)
            : Colors.transparent;

    final iconColor =
        selected ? Colors.orange : (widget.textColor.withOpacity(isHovered ? 0.9 : 0.7));

    return MouseRegion(
      onEnter: (_) => setState(() => hoveredIndex = index),
      onExit: (_) => setState(() => hoveredIndex = -1),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: ListTile(
          leading: Icon(icon, color: iconColor),
          title: Text(
            title,
            style: TextStyle(
              color: iconColor,
              fontWeight: selected ? FontWeight.bold : FontWeight.w500,
              letterSpacing: 0.3,
            ),
          ),
          onTap: () => controller.onTabChanged(index),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.controller.isDarkMode;
    final sidebarBg = isDark
        ? const LinearGradient(
            colors: [Color(0xFF2A2A2A), Color(0xFF1C1C1C)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          )
        : const LinearGradient(
            colors: [Color(0xFFFFF8F0), Color(0xFFF7E9DC)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          );

    return Container(
      width: 250,
      decoration: BoxDecoration(gradient: sidebarBg, boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 8,
          offset: const Offset(3, 0),
        )
      ]),
      child: Column(
        children: [
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.pets, color: Colors.orange, size: 30),
              SizedBox(width: 8),
              Text(
                "PetSorge Admin",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.orange,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Divider(thickness: 1, indent: 12, endIndent: 12),

          _navItem(Icons.dashboard_rounded, "Dashboard", 0),
          _navItem(Icons.home_work_rounded, "Accommodators", 1),
          _navItem(Icons.people_alt_rounded, "Pet Parents", 2),
          _navItem(Icons.school_rounded, "Trainers", 3),
          _navItem(Icons.local_hospital_rounded, "Doctors", 4),
          _navItem(Icons.settings_rounded, "Settings", 5),

          const Spacer(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: SwitchListTile(
              value: widget.controller.isDarkMode,
              onChanged: (_) => widget.controller.toggleDarkMode(),
              activeColor: Colors.orange,
              title: Text(
                widget.controller.isDarkMode ? "Dark Mode" : "Light Mode",
                style: TextStyle(
                  color: widget.textColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          const Divider(thickness: 0.7),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.redAccent),
            title: const Text("Logout", style: TextStyle(color: Colors.redAccent)),
            onTap: () {},
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

// ------------------ MAIN CONTENT AREA ------------------
class _MainContent extends StatelessWidget {
  final AdminController controller;
  const _MainContent({required this.controller});

  @override
  Widget build(BuildContext context) {
    switch (controller.selectedTabIndex) {
      case 0:
        return const _DashboardView();
      case 1:
        return const AdminAccommodatorApp();
      case 2:
        return const AdminPetParentApp();
      case 3:
        return const AdminTrainerApp();
      case 4:
        return const AdminDoctorApp();
      case 5:
        return const AdminSettingsView();
      default:
        return const Center(child: Text("Page not found"));
    }
  }
}

// ------------------ DASHBOARD VIEW ------------------
class _DashboardView extends StatelessWidget {
  const _DashboardView();

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<AdminController>(context);
    final isDark = controller.isDarkMode;
    final textColor = isDark ? Colors.white : Colors.black87;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Welcome, Admin 👋",
              style: TextStyle(
                  fontSize: 28, fontWeight: FontWeight.bold, color: textColor)),
          const SizedBox(height: 20),
          Wrap(
  spacing: 20,
  runSpacing: 20,
  children: [
    _StatCard("Accommodators", controller.accommodatorCount.toString(),
        Icons.home_work, Colors.blue),
    _StatCard("Pet Parents", controller.petParentCount.toString(),
        Icons.people_alt, Colors.green),
    _StatCard("Trainers", controller.trainerCount.toString(),
        Icons.school, Colors.orange),
    _StatCard("Doctors", controller.doctorCount.toString(),
        Icons.local_hospital, Colors.purple),
  ],
),

          const SizedBox(height: 40),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Expanded(child: _PieChartCard()),
              SizedBox(width: 30),
              Expanded(child: _BarChartCard()),
            ],
          ),
        ],
      ),
    );
  }
}

// ------------------ STAT CARD ------------------
class _StatCard extends StatelessWidget {
  final String title;
  final String count;
  final IconData icon;
  final Color color;
  const _StatCard(this.title, this.count, this.icon, this.color);

  @override
  Widget build(BuildContext context) {
    
    final isDark = Provider.of<AdminController>(context).isDarkMode;
    final cardColor = isDark ? Colors.grey[850]! : Colors.white;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: 260,
      height: 120,
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 10,
            offset: const Offset(3, 3),
          )
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.15),
            radius: 28,
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(width: 16),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(count,
                  style: const TextStyle(
                      fontSize: 28, fontWeight: FontWeight.bold)),
              Text(title, style: const TextStyle(color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }
}

// ------------------ PIE CHART ------------------
class _PieChartCard extends StatelessWidget {
  const _PieChartCard();

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<AdminController>(context);
    controller.fetchAllCounts();
    final isDark = Provider.of<AdminController>(context).isDarkMode;
    final cardColor = isDark ? Colors.grey[850]! : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black87;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(3, 3))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("User Distribution",
              style:
                  TextStyle(fontWeight: FontWeight.bold, color: textColor)),
          const SizedBox(height: 16),
          SizedBox(
            height: 200,
            child: PieChart(
              PieChartData(
                sectionsSpace: 4,
                centerSpaceRadius: 50,
                sections: [
                  PieChartSectionData(
                      color: Colors.blue,
                      value: controller.accommodatorCount.toDouble(),
                      title: "Accommodators",
                      radius: 70),
                  PieChartSectionData(
                      color: Colors.green,
                      value: controller.petParentCount.toDouble(),
                      title: "Parents",
                      radius: 70),
                  PieChartSectionData(
                      color: Colors.orange,
                      value: controller.trainerCount.toDouble(),
                      title: "Trainers",
                      radius: 70),
                  PieChartSectionData(
                      color: Colors.purple,
                      value: controller.doctorCount.toDouble(),
                      title: "Doctors",
                      radius: 70),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ------------------ BAR CHART ------------------
class _BarChartCard extends StatelessWidget {
  const _BarChartCard();

  @override
  Widget build(BuildContext context) {
    final isDark = Provider.of<AdminController>(context).isDarkMode;
    final cardColor = isDark ? Colors.grey[850]! : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black87;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(3, 3))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Monthly Bookings Overview",
              style:
                  TextStyle(fontWeight: FontWeight.bold, color: textColor)),
          const SizedBox(height: 16),
          SizedBox(
            height: 200,
            child: BarChart(
              BarChartData(
                borderData: FlBorderData(show: false),
                titlesData: FlTitlesData(
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        const months = ["Jan", "Feb", "Mar", "Apr", "May", "Jun"];
                        return Text(months[value.toInt() % 6],
                            style: TextStyle(color: textColor));
                      },
                    ),
                  ),
                ),
                barGroups: [
                  for (int i = 0; i < 6; i++)
                    BarChartGroupData(x: i, barRods: [
                      BarChartRodData(
                          toY: (50 + i * 10).toDouble(),
                          color: Colors.orangeAccent,
                          width: 16)
                    ]),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}