import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../Model/PetParentProfilePage_Model.dart';
import 'petParentDashboard_View.dart';

class EditParentProfilePage extends StatefulWidget {
  final ParentModel parent;

  const EditParentProfilePage({super.key, required this.parent});

  @override
  State<EditParentProfilePage> createState() => _EditParentProfilePageState();
}

class _EditParentProfilePageState extends State<EditParentProfilePage> {
  final _formKey = GlobalKey<FormState>();
  bool isSaving = false;

  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController addressController;
  late TextEditingController cityController;
  late TextEditingController stateController;

  String? profileImageUrl;
  File? _pickedImage;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.parent.name);
    emailController = TextEditingController(text: widget.parent.email);
    addressController = TextEditingController(text: widget.parent.address);
    cityController = TextEditingController(text: widget.parent.city);
    stateController = TextEditingController(text: widget.parent.state);
    profileImageUrl = widget.parent.profilePageUrl;
  }

  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) setState(() => _pickedImage = File(picked.path));
  }

  Future<String?> uploadImage(String uid) async {
    if (_pickedImage == null) return profileImageUrl;

    try {
      final ref = FirebaseStorage.instance.ref().child('parent_profiles/$uid.jpg');
      await ref.putFile(_pickedImage!);
      return await ref.getDownloadURL();
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Image upload failed: $e')));
      return null;
    }
  }

  Future<void> saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isSaving = true);

    try {
      final uid = widget.parent.id; // ✅ Use UID from ParentModel (Firestore)
      final updatedImageUrl = await uploadImage(uid);

      final updatedData = {
        'name': nameController.text.trim(),
        'email': emailController.text.trim(),
        'address': addressController.text.trim(),
        'city': cityController.text.trim(),
        'state': stateController.text.trim(),
        'profileImageUrl': updatedImageUrl ?? widget.parent.profilePageUrl,
      };

      // ✅ Use .set(merge:true) so it works whether the doc exists or not
      await FirebaseFirestore.instance
          .collection('Parents')
          .doc(uid)
          .set(updatedData, SetOptions(merge: true));

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profile updated successfully!')),
        );
        Navigator.pop(context, true);
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error updating profile: $e')));
    } finally {
      setState(() => isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile'),
        backgroundColor: Colors.orangeAccent,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              GestureDetector(
                onTap: pickImage,
                child: CircleAvatar(
                  radius: 55,
                  backgroundColor: Colors.orange.shade100,
                  backgroundImage: _pickedImage != null
                      ? FileImage(_pickedImage!)
                      : (profileImageUrl != null && profileImageUrl!.isNotEmpty
                          ? NetworkImage(profileImageUrl!) as ImageProvider
                          : null),
                  child: (_pickedImage == null &&
                          (profileImageUrl == null || profileImageUrl!.isEmpty))
                      ? const Icon(Icons.camera_alt,
                          size: 40, color: Colors.white)
                      : null,
                ),
              ),
              const SizedBox(height: 20),
              _buildTextField(nameController, "Full Name"),
              _buildTextField(emailController, "Email", enabled: false),
              _buildTextField(addressController, "Address"),
              _buildTextField(cityController, "City"),
              _buildTextField(stateController, "State"),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: isSaving ? null : saveProfile,
                icon: isSaving
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2))
                    : const Icon(Icons.save),
                label: const Text("Save Changes"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orangeAccent,
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label,
      {bool enabled = true}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextFormField(
        controller: controller,
        enabled: enabled,
        validator: (val) => val == null || val.isEmpty ? 'Enter $label' : null,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }
}
