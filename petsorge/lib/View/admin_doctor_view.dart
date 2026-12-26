import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:superx/Controller/admin_controller.dart';
import '../../Model/admin_model.dart';

class AdminDoctorApp extends StatelessWidget {
  const AdminDoctorApp({super.key});

  static const Color primaryColor = Color(0xFFF7B267);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color textColor = Color(0xFF3A3A3A);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Admin - Doctors',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: primaryColor,
        scaffoldBackgroundColor: backgroundColor,
      ),
      home: ChangeNotifierProvider(
        create: (_) => AdminController()..fetchDoctors(),
        child: const AdminDoctorListView(),
      ),
    );
  }
}

class AdminDoctorListView extends StatelessWidget {
  const AdminDoctorListView({super.key});

  @override
  Widget build(BuildContext context) {
    final adminController = Provider.of<AdminController>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Doctor Management',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: AdminDoctorApp.primaryColor,
      ),
      body: SafeArea(
        child: adminController.isLoading
            ? const Center(child: CircularProgressIndicator())
            : adminController.doctors.isEmpty
                ? const Center(
                    child: Text(
                      "No doctors found.",
                      style: TextStyle(
                        color: AdminDoctorApp.secondaryColor,
                        fontSize: 16,
                      ),
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: ListView.builder(
                      itemCount: adminController.doctors.length,
                      itemBuilder: (context, index) {
                        final doctor = adminController.doctors[index];
                        return _buildDoctorCard(context, doctor);
                      },
                    ),
                  ),
      ),
    );
  }

  Widget _buildDoctorCard(BuildContext context, DoctorList doctor) {
    final adminController =
        Provider.of<AdminController>(context, listen: false);

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListTile(
          leading: CircleAvatar(
            radius: 28,
            backgroundImage: doctor.profileImageUrl.isNotEmpty
                ? NetworkImage(doctor.profileImageUrl)
                : const AssetImage("assets/new.png") as ImageProvider,
            onBackgroundImageError: (_, __) {},
          ),
          title: Text(
            doctor.name,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AdminDoctorApp.textColor,
            ),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 4),
              Text(
                "Specialization: ${doctor.specialization}",
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 2),
              Text(
                "Experience: ${doctor.experienceYears} years",
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 2),
              Text(
                "Registration ID: ${doctor.registrationId}",
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 2),

              // ✅ Toggle Button for isVerified (boolean)
              Row(
                children: [
                  const Text(
                    "Verified: ",
                    style: TextStyle(color: Colors.grey),
                  ),
                  Switch(
                    value: doctor.isVerified,
                    activeColor: AdminDoctorApp.primaryColor,
                    onChanged: (value) async {
                      await adminController.toggleDoctorVerification(
                        doctor.id,
                        value,
                      );
                    },
                  ),
                ],
              ),

              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.star,
                      color: AdminDoctorApp.primaryColor, size: 16),
                  const SizedBox(width: 4),
                  Text(
                    doctor.rating.isNotEmpty ? doctor.rating : "N/A",
                    style: const TextStyle(color: Colors.black87),
                  ),
                ],
              ),
            ],
          ),
          trailing: IconButton(
            icon: const Icon(Icons.delete, color: Colors.redAccent),
            onPressed: () {
              _confirmDelete(context, doctor);
            },
          ),
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context, DoctorList doctor) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Delete Doctor"),
        content: Text("Are you sure you want to delete ${doctor.name}?"),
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
              controller.deleteDoctor(doctor.id);
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
