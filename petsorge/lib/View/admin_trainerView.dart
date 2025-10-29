import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:superx/Model/admin_model.dart';
import '../../controller/admin_controller.dart';
import '../../Model/admin_model.dart';

class AdminTrainerApp extends StatelessWidget {
  const AdminTrainerApp({super.key});

  static const Color primaryColor = Color(0xFFF7B267);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color textColor = Color(0xFF3A3A3A);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Admin - Trainers',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: primaryColor,
        scaffoldBackgroundColor: backgroundColor,
      ),
      home: ChangeNotifierProvider(
        create: (_) => AdminController()..fetchPetTrainers(),
        child: const AdminTrainerListView(),
      ),
    );
  }
}

class AdminTrainerListView extends StatelessWidget {
  const AdminTrainerListView({super.key});

  @override
  Widget build(BuildContext context) {
    final adminController = Provider.of<AdminController>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Trainer Management',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: AdminTrainerApp.primaryColor,
      ),
      body: SafeArea(
        child: adminController.isLoading
            ? const Center(child: CircularProgressIndicator())
            : adminController.trainers.isEmpty
                ? const Center(
                    child: Text(
                      "No trainers found.",
                      style: TextStyle(
                        color: AdminTrainerApp.secondaryColor,
                        fontSize: 16,
                      ),
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: ListView.builder(
                      itemCount: adminController.trainers.length,
                      itemBuilder: (context, index) {
                        final trainer = adminController.trainers[index];
                        return _buildTrainerCard(context, trainer);
                      },
                    ),
                  ),
      ),
    );
  }

  Widget _buildTrainerCard(BuildContext context, TrainerList trainer) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: ListTile(
        leading: CircleAvatar(
          radius: 28,
          backgroundImage: trainer.profileImage.isNotEmpty
              ? NetworkImage(trainer.profileImage)
              : const AssetImage("assets/new.png") as ImageProvider,
        ),
        title: Text(
          trainer.name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: AdminTrainerApp.textColor,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              "Specialty: ${trainer.expertiseArea}",
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 2),
            Text(
              "Experience: ${trainer.experience} years",
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 2),
            Row(
              children: [
                const Icon(Icons.star,
                    color: AdminTrainerApp.primaryColor, size: 16),
                const SizedBox(width: 4),
                Text(
                  "${trainer.isVerified}",
                  style: const TextStyle(color: Colors.black87),
                ),
              ],
            ),
          ],
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.redAccent),
          onPressed: () {
            //_confirmDelete(context, trainer);
          },
        ),
      ),
    );
  }

  // void _confirmDelete(BuildContext context, TrainerList trainer) {
  //   showDialog(
  //     context: context,
  //     builder: (_) => AlertDialog(
  //       title: const Text("Delete Trainer"),
  //       content: Text("Are you sure you want to delete ${trainer.name}?"),
  //       actions: [
  //         TextButton(
  //           child: const Text("Cancel"),
  //           onPressed: () => Navigator.pop(context),
  //         ),
  //         TextButton(
  //           child: const Text("Delete", style: TextStyle(color: Colors.red)),
  //           onPressed: () async {
  //             final controller =
  //                 Provider.of<AdminController>(context, listen: false);
  //             await controller.deleteTrainer(trainer.id);
  //             Navigator.pop(context);
  //           },
  //         ),
  //       ],
  //     ),
  //   );
  // }
}