import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:superx/Controller/doctorProfile_controller.dart';
import 'package:superx/View/LoginScreen_View.dart';
import 'package:superx/View/about_us_view.dart';

class DoctorProfileView extends StatefulWidget {
  const DoctorProfileView({super.key});

  @override
  State<DoctorProfileView> createState() => _DoctorProfileViewState();
}

class _DoctorProfileViewState extends State<DoctorProfileView> {
  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);
  static const Color backBottomColor = Color(0xFFFFEBD2);

  final controller = DoctorProfileController();
  final picker = ImagePicker();
  File? selectedImage;

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final addressController = TextEditingController();
  final cityController = TextEditingController();
  final clinicNameController = TextEditingController();
  final experienceYearsController = TextEditingController();
  final registrationIdController = TextEditingController();
  final specializationController = TextEditingController();
  final stateController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    await controller.loadDoctorData();

    if (controller.doctor != null) {
      final d = controller.doctor!;
      nameController.text = d.name;
      emailController.text = d.email;
      addressController.text = d.address!;
      cityController.text = d.city;
      clinicNameController.text = d.clinicName;
      experienceYearsController.text = d.experienceYears;
      registrationIdController.text = d.registrationId;
      specializationController.text = d.specialization;
      stateController.text = d.state;
    }

    // ✅ ensure UI rebuilds after loading
    setState(() {});
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    addressController.dispose();
    cityController.dispose();
    clinicNameController.dispose();
    experienceYearsController.dispose();
    registrationIdController.dispose();
    specializationController.dispose();
    stateController.dispose();
    super.dispose();
  }

  Future<void> _logout(BuildContext context) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Text(
          "Logout",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        content: const Text(
          "Are you sure you want to log out?",
          style: TextStyle(color: textColor),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text(
              "Cancel",
              style: TextStyle(color: secondaryColor),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () => Navigator.pop(context, true),
            child: const Text("Logout"),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await FirebaseAuth.instance.signOut();
      if (context.mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const PetSorgeLoginPage()),
          (route) => false,
        );
      }
    }
  }


  Future<void> pickImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        selectedImage = File(pickedFile.path);
      });
    }
  }

  Future<String?> _uploadImage(String uid) async {
    try {
      final ref = FirebaseStorage.instance
          .ref()
          .child('doctor_images')
          .child('$uid.jpg');
      await ref.putFile(selectedImage!);
      return await ref.getDownloadURL();
    } catch (e) {
      debugPrint("Error uploading image: $e");
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
  title: const Text(
    "My Profile",
    style: TextStyle(
      color: textColor,
      fontWeight: FontWeight.bold,
    ),
  ),
  backgroundColor: Colors.transparent,
  elevation: 0,
  centerTitle: true,
  iconTheme: const IconThemeData(color: textColor),
  actions: [
            PopupMenuButton<String>(
              icon: const Icon(Icons.more_vert, color: primaryColor),
              onSelected: (value) {
                if (value == 'about') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AboutUsView()),
                  );
                } else if (value == 'logout') {
                  _logout(context);
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 'about',
                  child: Row(
                    children: const [
                      Icon(Icons.info_outline, color: textColor, size: 20),
                      SizedBox(width: 10),
                      Text(
                        'About Us',
                        style: TextStyle(
                          color: textColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'logout',
                  child: Row(
                    children: const [
                      Icon(Icons.logout_rounded, color: textColor, size: 20),
                      SizedBox(width: 10),
                      Text(
                        'Logout',
                        style: TextStyle(
                          color: textColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              offset: const Offset(0, 45),
              color: backBottomColor,
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            const SizedBox(width: 10),
          ],
          
),
      
      body: controller.doctor == null
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Form(
                key: controller.formKey,
                child: Column(
                  children: [
                    // 👤 Profile Picture
                    Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        CircleAvatar(
                          radius: 55,
                          backgroundColor: secondaryColor.withOpacity(0.3),
                          backgroundImage: const AssetImage(
                                           "assets/profile_placeholder.png")
                                       as ImageProvider,
                              // ? FileImage(selectedImage!)
                              // : (controller.doctor!.profileImageUrl.isNotEmpty)
                              //     ? NetworkImage(
                              //         controller.doctor!.profileImageUrl)
                              //     : const AssetImage(
                              //             "assets/profile_placeholder.png")
                              //         as ImageProvider,
                        ),
                        Container(
                          decoration: const BoxDecoration(
                            color: primaryColor,
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.camera_alt,
                                color: Colors.white),
                            onPressed: pickImage,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),

                    // 📝 Text Fields
                    _textField("Full Name", Icons.person_rounded,
                        nameController, false),
                    _textField("Email", Icons.email_rounded, emailController,
                        false),
                    _textField("Address", Icons.location_on_rounded,
                        addressController, false),
                    _textField("City", Icons.location_city_rounded,
                        cityController, false),
                    _textField("Clinic Name", Icons.local_hospital_rounded,
                        clinicNameController, false),
                    _textField("Experience (years)", Icons.work_rounded,
                        experienceYearsController, true),
                    _textField("Registration ID", Icons.badge_rounded,
                        registrationIdController, false),
                    _textField("Specialization", Icons.medical_services_rounded,
                        specializationController, false),
                    _textField("State", Icons.map_rounded, stateController,
                        false),

                    const SizedBox(height: 25),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () async {
                          if (controller.doctor == null) return;
                          final d = controller.doctor!;
                          // String? imageUrl = d.profileImageUrl;

                          // if (selectedImage != null) {
                          //   imageUrl = await _uploadImage(d.registrationId);
                          // }

                          d.name = nameController.text.trim();
                          d.email = emailController.text.trim();
                          d.address = addressController.text.trim();
                          d.city = cityController.text.trim();
                          d.clinicName = clinicNameController.text.trim();
                          d.experienceYears =
                              experienceYearsController.text.trim();
                          d.registrationId =
                              registrationIdController.text.trim();
                          d.specialization =
                              specializationController.text.trim();
                          d.state = stateController.text.trim();
                          // d.profileImageUrl = imageUrl ?? d.profileImageUrl;

                          await controller.saveProfile(context);

                          Navigator.of(context).pop();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14)),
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

  Widget _textField(String label, IconData icon,
      TextEditingController controller, bool isInt,
      {int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: isInt ? TextInputType.number : TextInputType.text,
        inputFormatters:
            isInt ? [FilteringTextInputFormatter.digitsOnly] : [],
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
          if (value == null || value.isEmpty) {
            return "Please enter your $label";
          }
          return null;
        },
      ),
    );
  }
}
