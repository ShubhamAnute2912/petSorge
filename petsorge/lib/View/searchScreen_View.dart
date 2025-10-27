import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:superx/Controller/accommodator_list_controller.dart';
import 'package:superx/Model/fetchAccommodatorList.dart';
import 'package:superx/View/accommodator_detail_screen.dart';
import 'package:superx/View/accommodator_list_view.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String query = '';

  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    Future.microtask(() {
      Provider.of<AccommodatorListController>(context, listen: false)
          .fetchAccommodators();
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<AccommodatorListController>(context);
    final List<fetchAccommodatorList> filteredList = controller.accommodators
        .where((acc) =>
            acc.name.toLowerCase().contains(query.toLowerCase()) ||
            acc.type.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "Search Services 🐶",
          style: TextStyle(
              fontSize: 20, fontWeight: FontWeight.bold, color: textColor),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: textColor),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // 🔍 Search bar
            TextField(
              onChanged: (val) {
                setState(() {
                  query = val;
                });
              },
              decoration: InputDecoration(
                hintText: "Search by name or type...",
                prefixIcon: const Icon(Icons.search, color: secondaryColor),
                filled: true,
                fillColor: const Color(0xFFFFF1E0),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 📂 Category Tabs
            TabBar(
              controller: _tabController,
              indicatorColor: primaryColor,
              labelColor: primaryColor,
              unselectedLabelColor: Colors.grey,
              tabs: const [
                Tab(text: "Accommodators"),
                Tab(text: "Trainers"),
                Tab(text: "Doctors"),
              ],
            ),

            const SizedBox(height: 12),

            // 📋 Results
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildResultList(context, filteredList, controller),
                  _buildPlaceholder("Trainer results coming soon 🐕"),
                  _buildPlaceholder("Doctor results coming soon 🩺"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholder(String text) {
    return Center(
      child: Text(
        text,
        style: const TextStyle(color: Colors.grey, fontSize: 16),
      ),
    );
  }

  Widget _buildResultList(BuildContext context,
      List<fetchAccommodatorList> filteredList, AccommodatorListController controller) {
    if (controller.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (filteredList.isEmpty) {
      return const Center(
        child: Text(
          "No results found.",
          style: TextStyle(color: Colors.grey, fontSize: 16),
        ),
      );
    }

    return ListView.builder(
      itemCount: filteredList.length,
      itemBuilder: (context, index) {
        final acc = filteredList[index];
        return GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AccommodatorDetailScreen(accommodator: acc),
            ),
          ),
          child: Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 2,
            child: ListTile(
              leading: CircleAvatar(
                radius: 28,
                backgroundImage: acc.imageUrl.isNotEmpty
                    ? NetworkImage(acc.imageUrl)
                    : const AssetImage("assets/placeholder_pet.png")
                        as ImageProvider,
              ),
              title: Text(
                acc.name,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: textColor),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(acc.type,
                      style: const TextStyle(color: secondaryColor)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star,
                          color: primaryColor, size: 16),
                      const SizedBox(width: 4),
                      Text("${acc.rating}",
                          style: const TextStyle(color: textColor)),
                      const SizedBox(width: 16),
                      const Icon(Icons.location_on,
                          color: Colors.grey, size: 16),
                      const SizedBox(width: 4),
                      Text("${acc.distance} km",
                          style: const TextStyle(color: textColor)),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
