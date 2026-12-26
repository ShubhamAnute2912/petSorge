import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:superx/Controller/accommodator_list_controller.dart';
import 'package:superx/Controller/trainer_list_controller.dart';
import 'package:superx/Controller/doctorview_Controller.dart';
import 'package:superx/Model/fetchAccommodatorList.dart';
import 'package:superx/Model/fetchTrainerList.dart';
import 'package:superx/Model/doctorFetchList.dart';
import 'package:superx/View/TrainerDetailScreen.dart';
import 'package:superx/View/accommodator_detail_screen.dart';
import 'package:superx/View/doctorDetailScreen_View.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ MultiProvider — provides all three controllers
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AccommodatorListController()..fetchAccommodators()),
        ChangeNotifierProvider(create: (_) => TrainerListController()..fetchTrainers()),
        ChangeNotifierProvider(create: (_) => DoctorController()..fetchDoctors()),
      ],
      child: const _SearchScreenBody(),
    );
  }
}

class _SearchScreenBody extends StatefulWidget {
  const _SearchScreenBody();

  @override
  State<_SearchScreenBody> createState() => _SearchScreenBodyState();
}

class _SearchScreenBodyState extends State<_SearchScreenBody>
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
  }

  @override
  Widget build(BuildContext context) {
    final accommodatorController = Provider.of<AccommodatorListController>(context);
    final trainerController = Provider.of<TrainerListController>(context);
    final doctorController = Provider.of<DoctorController>(context);

    final filteredAccommodators = accommodatorController.accommodators
        .where((acc) =>
            acc.name.toLowerCase().contains(query.toLowerCase()) ||
            acc.type.toLowerCase().contains(query.toLowerCase()))
        .toList();

    final filteredTrainers = trainerController.trainers
        .where((t) =>
            t.name.toLowerCase().contains(query.toLowerCase()) ||
            t.specialty.toLowerCase().contains(query.toLowerCase()))
        .toList();

    final filteredDoctors = doctorController.doctors 
        .where((d) =>
            d.name.toLowerCase().contains(query.toLowerCase()) ||
            d.specialization.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "Search Accounts!",
          style: TextStyle(
              fontSize: 20, fontWeight: FontWeight.bold, color: textColor),
        ),
        // centerTitle: true,
        iconTheme: const IconThemeData(color: textColor),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // 🔍 Search Bar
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

            // 📂 Tabs
            TabBar(
              controller: _tabController,
              indicatorColor: primaryColor,
              labelColor: primaryColor,
              unselectedLabelColor: Colors.grey,
              tabs: const [
                Tab(text: "Accommodators",icon: Icon(Icons.home_filled),),
                Tab(text: "Trainers",icon: Icon(Icons.pets),),
                Tab(text: "Doctors",icon: Icon(Icons.local_hospital),),
              ],
            ),

            const SizedBox(height: 12),

            // 📋 Results per Tab
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildAccommodatorList(filteredAccommodators, accommodatorController),
                  _buildTrainerList(filteredTrainers, trainerController),
                  _buildDoctorList(filteredDoctors, doctorController),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🏠 Accommodators
  Widget _buildAccommodatorList(
      List<fetchAccommodatorList> list, AccommodatorListController controller) {
    if (controller.isLoading) return const Center(child: CircularProgressIndicator());
    if (list.isEmpty) return _buildPlaceholder("No Accommodators found.");
    return _buildCommonList(list, (acc) => AccommodatorDetailScreen(accommodator: acc),
        (acc) => acc.name, (acc) => acc.type, (acc) => acc.imageUrl,
        rating: (acc) => acc.rating, distance: (acc) => acc.distance);
  }

  // 🐕 Trainers
  Widget _buildTrainerList(List<fetchTrainerList> list, TrainerListController controller) {
  if (controller.isLoading) return const Center(child: CircularProgressIndicator());
  if (list.isEmpty) return _buildPlaceholder("No Trainers found.");
  return _buildCommonList(
    list,
    (t) => TrainerDetailScreen(trainer: t),
    (t) => t.name,
    (t) => t.specialty,
    (t) => t.profileImageUrl, // ✅ FIXED — correct image field
    rating: (t) => t.rating,
    distance: (t) => t.distance,
  );
}

  // 🩺 Doctors
  Widget _buildDoctorList(List<Doctorfetchlist> list, DoctorController controller) {
    if (controller.isLoading) return const Center(child: CircularProgressIndicator());
    if (list.isEmpty) return _buildPlaceholder("No Doctors found.");
    return _buildCommonList(list, (d) => DoctorDetailScreen(dc: d),
        (d) => d.name, (d) => d.specialization, (d) => d.profileImageUrl,
        rating: (d) => 4.5, distance: (d) => 2);
  }

  // 🌸 Common List Builder
  Widget _buildCommonList<T>(
    List<T> items,
    Widget Function(T) detailScreen,
    String Function(T) name,
    String Function(T) subtitle,
    String Function(T) imageUrl, {
    required double Function(T) rating,
    required double Function(T) distance,
  }) {
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final data = items[index];
        return GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => detailScreen(data)),
          ),
          child: Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 2,
            child: ListTile(
              leading: CircleAvatar(
                radius: 28,
                backgroundImage: imageUrl(data).isNotEmpty
                    ? NetworkImage(imageUrl(data))
                    : const AssetImage("assets/placeholder_pet.png") as ImageProvider,
              ),
              title: Text(
                name(data),
                style: const TextStyle(fontWeight: FontWeight.bold, color: textColor),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(subtitle(data), style: const TextStyle(color: secondaryColor)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star, color: primaryColor, size: 16),
                      const SizedBox(width: 4),
                      Text("${rating(data)}",
                          style: const TextStyle(color: textColor)),
                      const SizedBox(width: 16),
                      const Icon(Icons.location_on, color: Colors.grey, size: 16),
                      const SizedBox(width: 4),
                      Text("${distance(data)} km",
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

  Widget _buildPlaceholder(String text) => Center(
        child: Text(
          text,
          style: const TextStyle(color: Colors.grey, fontSize: 16),
        ),
      );
}
