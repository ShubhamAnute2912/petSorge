import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:superx/Controller/admin_controller.dart';
import '../../Model/admin_model.dart';

class AdminAccommodatorApp extends StatelessWidget {
  const AdminAccommodatorApp({super.key});

  static const Color primaryColor = Color(0xFFF7B267);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color textColor = Color(0xFF3A3A3A);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Admin - Accommodators',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: primaryColor,
        scaffoldBackgroundColor: backgroundColor,
      ),
      home: ChangeNotifierProvider(
        create: (_) => AdminController()..fetchAccommodators(),
        child: const AdminAccommodatorListView(),
      ),
    );
  }
}

class AdminAccommodatorListView extends StatelessWidget {
  const AdminAccommodatorListView({super.key});

  @override
  Widget build(BuildContext context) {
    final adminController = Provider.of<AdminController>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Accommodator Management',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: AdminAccommodatorApp.primaryColor,
      ),
      body: SafeArea(
        child: adminController.isLoading
            ? const Center(child: CircularProgressIndicator())
            : adminController.accommodators.isEmpty
                ? const Center(
                    child: Text(
                      "No accommodators found.",
                      style: TextStyle(
                        color: AdminAccommodatorApp.secondaryColor,
                        fontSize: 16,
                      ),
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: ListView.builder(
                      itemCount: adminController.accommodators.length,
                      itemBuilder: (context, index) {
                        final acc = adminController.accommodators[index];
                        return _buildAccommodatorCard(context, acc);
                      },
                    ),
                  ),
      ),
    );
  }

  Widget _buildAccommodatorCard(BuildContext context, AccommodatorList acc) {
    final adminController =
        Provider.of<AdminController>(context, listen: false);

    // Convert String isVerified ("true"/"false") to bool safely
    final bool isVerifiedBool =
        acc.isVerified.toString().toLowerCase() == 'true';

    // Handle valid image UR

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListTile(
          leading: CircleAvatar(
            radius: 28,
            backgroundImage: NetworkImage(acc.imageUrl),
            onBackgroundImageError: (_, __) {},
          ),
          title: Text(
            acc.name,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AdminAccommodatorApp.textColor,
            ),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 4),
              Text("Email: ${acc.email}",
                  style: const TextStyle(color: Colors.grey)),
              const SizedBox(height: 2),
              Row(
                children: [
                  const Text(
                    "Verified: ",
                    style: TextStyle(color: Colors.grey),
                  ),
                  Switch(
                    value: isVerifiedBool,
                    activeColor: AdminAccommodatorApp.primaryColor,
                    onChanged: (value) async {
                      // Convert back to "true" or "false" before saving
                      await adminController.toggleAccommodatorVerification(
                        acc.id,
                        value ? true : false,
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text("Max Pets Allowed: ${acc.maxPetsAllowed}",
                  style: const TextStyle(color: Colors.grey)),
              const SizedBox(height: 2),
              Text("Available Time Slots: ${acc.availableTimeSlots}",
                  style: const TextStyle(color: Colors.grey)),
              const SizedBox(height: 2),
              Text("Provide Food: ${acc.provideFood ? 'Yes' : 'No'}",
                  style: const TextStyle(color: Colors.grey)),
              const SizedBox(height: 2),
              Text("Available Space: ${acc.availableSpace ? 'Yes' : 'No'}",
                  style: const TextStyle(color: Colors.grey)),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.star,
                      color: AdminAccommodatorApp.primaryColor, size: 16),
                  const SizedBox(width: 4),
                  Text(
                    acc.rating.isNotEmpty ? acc.rating : "N/A",
                    style: const TextStyle(color: Colors.black87),
                  ),
                  const SizedBox(width: 10),
                  const Icon(Icons.location_on,
                      color: Colors.redAccent, size: 16),
                  const SizedBox(width: 4),
                  Text(
                    acc.distance.isNotEmpty ? "${acc.distance} km" : "Unknown",
                    style: const TextStyle(color: Colors.black87),
                  ),
                ],
              ),
            ],
          ),
          trailing: IconButton(
            icon: const Icon(Icons.delete, color: Colors.redAccent),
            onPressed: () {
              _confirmDelete(context, acc);
            },
          ),
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context, AccommodatorList acc) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Delete Accommodator"),
        content: Text("Are you sure you want to delete ${acc.name}?"),
        actions: [
          TextButton(
            child: const Text("Cancel"),
            onPressed: () => Navigator.pop(context),
          ),
          TextButton(
            child: const Text("Delete", style: TextStyle(color: Colors.red)),
            onPressed: () async {
              final controller =
                  Provider.of<AdminController>(context, listen: false);
              controller.deleteAccommodator(acc.id);
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
