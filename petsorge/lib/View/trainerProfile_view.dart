import 'package:flutter/material.dart';
import 'package:superx/Controller/trainerProfile_Controller.dart';


class TrainerProfileView extends StatefulWidget {
  const TrainerProfileView({super.key});

  @override
  State<TrainerProfileView> createState() => _TrainerProfileViewState();
}

class _TrainerProfileViewState extends State<TrainerProfileView> {
  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);

  final controller = TrainerProfileController();
  @override
void initState() {
  super.initState();
  controller.loadTrainerData().then((_) {
    setState(() {}); // ✅ Rebuild UI once data is loaded
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: textColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Trainer Profile",
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
      ),

      body: controller.trainer == null
    ? const Center(child: CircularProgressIndicator()) // ✅ first frame
    : SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Form(
          key: controller.formKey,
          child: Column(
            children: [
              // Profile Picture
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  CircleAvatar(
                    radius: 55,
                    backgroundColor: secondaryColor.withOpacity(0.3),
                    backgroundImage: controller.trainer!.img!.isNotEmpty
                    ? NetworkImage(controller.trainer!.img!)
                    : const AssetImage("assets/placeholder_pet.png")
                        as ImageProvider,
                  ),
                  Container(
                    decoration: const BoxDecoration(
                      color: primaryColor,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.camera_alt, color: Colors.white),
                      onPressed: () {},
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              _buildTextField("Full Name", controller.trainer!.name, Icons.person_rounded),
              _buildTextField("Email", controller.trainer!.email, Icons.email_rounded),
              _buildTextField("Phone Number", controller.trainer!.phone, Icons.phone_rounded),
              _buildTextField("Address", controller.trainer!.address, Icons.location_on_rounded),
              _buildTextField("Training Type", controller.trainer!.trainingType, Icons.pets_rounded),
              _buildTextField("Experience", controller.trainer!.experience, Icons.work_rounded),
              _buildTextField("Session Charge", controller.trainer!.sessionCharge, Icons.currency_rupee_rounded),
              _buildTextField("Availability Days", controller.trainer!.availabilityDays, Icons.calendar_today_rounded),
              _buildTextField("About", controller.trainer!.about, Icons.info_outline_rounded, maxLines: 3),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => controller.saveProfile(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text(
                    "Save Changes",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, String initialValue, IconData icon, {int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        initialValue: initialValue,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: secondaryColor),
          filled: true,
          fillColor: const Color(0xFFFFF1E0),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) return "Please enter your $label";
          return null;
        },
      ),
    );
  }
}