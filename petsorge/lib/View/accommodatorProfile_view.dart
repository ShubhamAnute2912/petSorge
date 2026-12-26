import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:superx/Controller/accommodatorProfile_controller.dart';
import 'package:superx/View/LoginScreen_View.dart';
import 'package:superx/View/about_us_view.dart';

class AccommodatorProfileView extends StatefulWidget {
  const AccommodatorProfileView({super.key});

  @override
  State<AccommodatorProfileView> createState() => _AccommodatorProfileViewState();
}

class _AccommodatorProfileViewState extends State<AccommodatorProfileView> {
  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);
  static const Color backBottomColor = Color(0xFFFFEBD2);

  final controller = AccommodatorProfileController();
  final picker = ImagePicker();
  File? selectedImage;

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final experienceController = TextEditingController();
  final maxPetsAllowedController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    await controller.loadAccommodatorData();

    if (controller.accommodator != null) {
      final a = controller.accommodator!;
      nameController.text = a.name;
      emailController.text = a.email;
      experienceController.text = a.experience;
      maxPetsAllowedController.text = a.maxPetsAllowed;
    }

    setState(() {});
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    experienceController.dispose();
    maxPetsAllowedController.dispose();
    super.dispose();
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
      final ref =
          FirebaseStorage.instance.ref().child('accommodator_images').child('$uid.jpg');
      await ref.putFile(selectedImage!);
      return await ref.getDownloadURL();
    } catch (e) {
      debugPrint("Error uploading image: $e");
      return null;
    }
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
      
      body: controller.accommodator == null
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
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
                          backgroundImage: selectedImage != null
                              ? FileImage(selectedImage!)
                              : (controller.accommodator!.profileImageUrl.isNotEmpty)
                                  ? NetworkImage(controller.accommodator!.profileImageUrl)
                                  : const AssetImage("assets/profile_placeholder.png")
                                      as ImageProvider,
                        ),
                        Container(
                          decoration: const BoxDecoration(
                            color: primaryColor,
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.camera_alt, color: Colors.white),
                            onPressed: pickImage,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),

                    // 📝 Text Fields
                    _textField("Full Name", Icons.person_rounded, nameController, false),
                    _textField("Email", Icons.email_rounded, emailController, false),
                    _textField("Experience (years)", Icons.work_rounded,
                        experienceController, true),
                    _textField("Max Pets Allowed", Icons.pets_rounded,
                        maxPetsAllowedController, true),

                    const SizedBox(height: 25),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () async {
                          if (controller.accommodator == null) return;
                          final a = controller.accommodator!;
                          String? imageUrl = a.profileImageUrl;

                          // if (selectedImage != null) {
                          //   imageUrl = await _uploadImage(a.uid);
                          // }

                          a.name = nameController.text.trim();
                          a.email = emailController.text.trim();
                          a.experience = experienceController.text.trim();
                          a.maxPetsAllowed = maxPetsAllowedController.text.trim();
                          // a.profileImageUrl = imageUrl ?? a.profileImageUrl;

                          await controller.saveProfile(context);
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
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

  Widget _textField(
      String label, IconData icon, TextEditingController controller, bool isInt,
      {int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: isInt ? TextInputType.number : TextInputType.text,
        inputFormatters: isInt ? [FilteringTextInputFormatter.digitsOnly] : [],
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
