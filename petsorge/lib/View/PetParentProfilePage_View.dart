import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:superx/View/EditParentProfilePage_View.dart';
import 'package:superx/View/about_us_view.dart';
import '../Controller/PetParentProfilePage_Controller.dart';
import '../Model/PetParentProfilePage_Model.dart';
import '../Model/petProfilePage_model.dart';
import 'EditPetProfilePage_View.dart';
import 'LoginScreen_View.dart';
import 'petParentDashboard_View.dart';

class PetParentProfilePage extends StatefulWidget {
  const PetParentProfilePage({super.key});

  @override
  State<PetParentProfilePage> createState() => _PetParentProfilePageState();
}

class _PetParentProfilePageState extends State<PetParentProfilePage> {
  final controller = PetParentProfileController();
  ParentModel? parent;
  List<PetModel> pets = [];
  bool isLoading = true;

  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color backBottomColor = Color(0xFFFFEBD2);
  static const Color textColor = Color(0xFF3A3A3A);

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  Future<void> loadProfile() async {
    final fetchedParent = await controller.fetchParentProfile();
    if (fetchedParent != null) {
      final fetchedPets = await controller.fetchPets(fetchedParent.id);
      setState(() {
        parent = fetchedParent;
        pets = fetchedPets;
        isLoading = false;
      });
    } else {
      setState(() => isLoading = false);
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
    return Theme(
      data: Theme.of(context).copyWith(
        popupMenuTheme: PopupMenuThemeData(
          color: backBottomColor, // Popup background color
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(color: textColor),
          elevation: 6,
        ),
      ),
      child: Scaffold(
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

        body: isLoading
            ? const Center(child: CircularProgressIndicator())
            : parent == null
                ? const Center(child: Text("No profile found"))
                : SingleChildScrollView(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 50,
                          backgroundColor: secondaryColor.withOpacity(0.4),
                          backgroundImage: parent!.profilePageUrl.isNotEmpty
                              ? NetworkImage(parent!.profilePageUrl)
                              : null,
                          child: parent!.profilePageUrl.isEmpty
                              ? const Icon(Icons.person, color: Colors.white, size: 50)
                              : null,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          parent!.name,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: textColor,
                          ),
                        ),
                        Text(
                          parent!.email,
                          style: const TextStyle(color: Colors.grey),
                        ),
                        Text(
                          parent!.city,
                          style: const TextStyle(color: Colors.grey),
                        ),
                        const SizedBox(height: 15),

                        ElevatedButton.icon(
                          onPressed: () async {
                            final updated = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => EditParentProfilePage(parent: parent!),
                              ),
                            );
                            if (updated == true) loadProfile();
                          },
                          icon: const Icon(Icons.edit),
                          label: const Text("Edit Profile"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            foregroundColor: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 25),

                        Align(
                          alignment: Alignment.centerLeft,
                          child: const Text(
                            "Your Pets",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: textColor,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),

                        pets.isEmpty
                            ? const Text("No pets added yet")
                            : SizedBox(
                                height: 120,
                                child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: pets.length,
                                  itemBuilder: (context, index) {
                                    final pet = pets[index];
                                    return GestureDetector(
                                      onTap: () => Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => EditPetProfilePage(
                                            petId: pet.id,
                                            parentId: parent!.id,
                                            existingPet: pet,
                                          ),
                                        ),
                                      ).then((_) => loadProfile()),
                                      child: Container(
                                        margin: const EdgeInsets.only(right: 15),
                                        child: Column(
                                          children: [
                                            CircleAvatar(
                                              radius: 40,
                                              backgroundImage:
                                                  pet.profileImage.isNotEmpty
                                                      ? NetworkImage(pet.profileImage)
                                                      : null,
                                              backgroundColor: Colors.grey[300],
                                              child: pet.profileImage.isEmpty
                                                  ? const Icon(Icons.pets, size: 35)
                                                  : null,
                                            ),
                                            const SizedBox(height: 5),
                                            Text(
                                              pet.name,
                                              style: const TextStyle(
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                        const SizedBox(height: 10),

                        ElevatedButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    EditPetProfilePage(parentId: parent!.id),
                              ),
                            ).then((_) => loadProfile());
                          },
                          icon: const Icon(Icons.add),
                          label: const Text("Add Pet"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            foregroundColor: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 30),
                      ],
                    ),
                  ),
      ),
    );
  }
}
