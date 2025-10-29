import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:superx/Controller/admin_controller.dart';
import '../../Controller/admin_controller.dart';
import '../../Model/admin_model.dart';

class AdminPetParentApp extends StatelessWidget {
  const AdminPetParentApp({super.key});

  static const Color primaryColor = Color(0xFFF7B267);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color textColor = Color(0xFF3A3A3A);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Admin - Pet Parents',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: primaryColor,
        scaffoldBackgroundColor: backgroundColor,
      ),
      home: ChangeNotifierProvider(
        create: (_) => AdminController()..fetchPetParents(),
        child: const AdminPetParentListView(),
      ),
    );
  }
}

class AdminPetParentListView extends StatelessWidget {
  const AdminPetParentListView({super.key});

  @override
  Widget build(BuildContext context) {
    final adminController = Provider.of<AdminController>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Pet Parent Management',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: AdminPetParentApp.primaryColor,
      ),
      body: SafeArea(
        child: adminController.isLoading
            ? const Center(child: CircularProgressIndicator())
            : adminController.parents.isEmpty
                ? const Center(
                    child: Text(
                      "No pet parents found.",
                      style: TextStyle(
                        color: AdminPetParentApp.secondaryColor,
                        fontSize: 16,
                      ),
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: ListView.builder(
                      itemCount: adminController.parents.length,
                      itemBuilder: (context, index) {
                        final parent = adminController.parents[index];
                        return _buildParentCard(context, parent);
                      },
                    ),
                  ),
      ),
    );
  }

  Widget _buildParentCard(BuildContext context, PetParentList parent) {
    final adminController = Provider.of<AdminController>(context, listen: false);

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: ListTile(
        leading: CircleAvatar(
          radius: 28,
          backgroundImage: parent.parentProfileImage.isNotEmpty
              ? NetworkImage(parent.parentProfileImage)
              : const AssetImage("assets/new.png") as ImageProvider,
        ),
        title: Text(
          parent.name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: AdminPetParentApp.textColor,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              "Email: ${parent.email}",
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 2),
            Text(
              "Address: ${parent.address}",
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 2),
            Text(
              "Verified: ${parent.isVerified}",
              style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.redAccent),
          onPressed: () {
            _confirmDelete(context, parent, adminController);
          },
        ),
      ),
    );
  }

  void _confirmDelete(
      BuildContext context, PetParentList petParent, AdminController controller) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Delete Pet Parent"),
        content: Text("Are you sure you want to delete ${petParent.name}?"),
        actions: [
          TextButton(
            child: const Text("Cancel"),
            onPressed: () => Navigator.pop(context),
          ),
          TextButton(
            child: const Text("Delete", style: TextStyle(color: Colors.red)),
            onPressed: () async {
              controller.deleteParent(petParent.id);
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}