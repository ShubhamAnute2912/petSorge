import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:superx/View/LoginScreen_View.dart';

class SignUpController {
  // 🔹 Step 1 controllers
  final TextEditingController nameController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController stateController = TextEditingController();

  // 🔹 User Type Selection
  final List<String> userTypes = ["Pet Parent", "Accommodator", "Pet Doctor", "Trainer"];
  final List<String> statesIndia = ["Andhra Pradesh",
  "Arunachal Pradesh",
  "Assam",
  "Bihar",
  "Chhattisgarh",
  "Goa",
  "Gujarat",
  "Haryana",
  "Himachal Pradesh",
  "Jharkhand",
  "Karnataka",
  "Kerala",
  "Madhya Pradesh",
  "Maharashtra",
  "Manipur",
  "Meghalaya",
  "Mizoram",
  "Nagaland",
  "Odisha",
  "Punjab",
  "Rajasthan",
  "Sikkim",
  "Tamil Nadu",
  "Telangana",
  "Tripura",
  "Uttar Pradesh",
  "Uttarakhand",
  "West Bengal",
  "Andaman and Nicobar Islands",
  "Chandigarh",
  "Dadra and Nagar Haveli and Daman and Diu",
  "Delhi",
  "Jammu and Kashmir",
  "Ladakh",
  "Lakshadweep",
  "Puducherry"];
  String? selectedUserType;
  String? selectedState;
  PetSorgeLoginPage pt =PetSorgeLoginPage();


  // 🔹 Profile Photo
  File? profileImage;

  // 🔹 Uploaded Files
  File? certificateFile;
  File? facilityPhoto;

  // 🔹 Step 2: Common Authentication Fields
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  // 🔹 Password visibility
  static final ValueNotifier<bool> obscureTextNotifier = ValueNotifier<bool>(true);
  static void togglePasswordVisibility() {
    obscureTextNotifier.value = !obscureTextNotifier.value;
  }

  // 🔹 Yes/No Dropdown options
  final List<String> yesNoOptions = ["Yes", "No"];

  // 🔹 User Type–Specific Field Controllers
  // (these are optional — only used depending on selectedUserType)
  // 🏠 Accommodator
  final TextEditingController experienceController = TextEditingController();
  final TextEditingController availableSlotsController = TextEditingController();
  final TextEditingController availableServicesController = TextEditingController();
  final TextEditingController maxPetsController = TextEditingController();
  String? provideFood; // dropdown
  String? spaceAvailable; // dropdown
  String? acAvailable; // dropdown
  String? cctvAvailable; // dropdown

  // 🩺 Pet Doctor
  final TextEditingController specializationController = TextEditingController();
  final TextEditingController clinicNameController = TextEditingController();
  final TextEditingController registrationIdController = TextEditingController();
  final TextEditingController doctorExperienceController = TextEditingController();

  // 🐾 Trainer
  final TextEditingController expertiseController = TextEditingController();
  final TextEditingController trainingExperienceController = TextEditingController();
  final TextEditingController trainingStyleController = TextEditingController();
  final TextEditingController pricePerSessionController = TextEditingController();

  // ✅ Step 1 validation
  bool isPart1Valid(BuildContext context) {
    if (nameController.text.isEmpty ||
        usernameController.text.isEmpty ||
        cityController.text.isEmpty ||
        stateController.text.isEmpty ||
        selectedUserType == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields and select a user type")),
      );
      return false;
    }
    return true;
  }

  // ✅ Collect Step 1 data
  Map<String, String> getPart1Data() {
    return {
      "name": nameController.text.trim(),
      "username": usernameController.text.trim(),
      "city": cityController.text.trim(),
      "state": stateController.text.trim(),
      "userType": selectedUserType ?? "",
    };
  }

  // ✅ Collect Step 2 data (all fields + dropdowns)
  Map<String, dynamic> getFullSignupData() {
    return {
      // ---------- Common ----------
      "email": emailController.text.trim(),
      "password": passwordController.text.trim(),
      "confirmPassword": confirmPasswordController.text.trim(),

      // ---------- Profile ----------
      "profileImagePath": profileImage?.path,

      // ---------- Pet Parent ----------
      // (Pets handled separately via _petProfilesSection UI)

      // ---------- Accommodator ----------
      "experience": experienceController.text.trim(),
      "availableSlots": availableSlotsController.text.trim(),
      "availableServices": availableServicesController.text.trim(),
      "maxPets": maxPetsController.text.trim(),
      "provideFood": provideFood,
      "spaceAvailable": spaceAvailable,
      "acAvailable": acAvailable,
      "cctvAvailable": cctvAvailable,
      "facilityPhotoPath": facilityPhoto?.path,

      // ---------- Pet Doctor ----------
      "specialization": specializationController.text.trim(),
      "clinicName": clinicNameController.text.trim(),
      "registrationId": registrationIdController.text.trim(),
      "yearsOfExperience": doctorExperienceController.text.trim(),
      "certificatePath": certificateFile?.path,

      // ---------- Trainer ----------
      "expertiseArea": expertiseController.text.trim(),
      "trainingExperience": trainingExperienceController.text.trim(),
      "trainingStyle": trainingStyleController.text.trim(),
      "pricePerSession": pricePerSessionController.text.trim(),
    };
  }

  // 🧱 Generic Text Field
  Widget _buildField(String label, {TextEditingController? controller}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: const Color(0xFFFFF1E0),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  // 🧱 Dropdown Field
  Widget _buildDropdownField(
    String label, {
    required String? selectedValue,
    required Function(String?) onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: DropdownButtonFormField<String>(
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: const Color(0xFFFFF1E0),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
        ),
        value: selectedValue,
        items: yesNoOptions.map((val) => DropdownMenuItem(value: val, child: Text(val))).toList(),
        onChanged: onChanged,
      ),
    );
  }

  void submitSignup(){
    return;
  }

  // 🔒 Password Field
  Widget _buildPasswordField(String label, {TextEditingController? controller}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: ValueListenableBuilder<bool>(
        valueListenable: obscureTextNotifier,
        builder: (context, obscureText, _) {
          return TextFormField(
            controller: controller,
            obscureText: obscureText,
            decoration: InputDecoration(
              labelText: label,
              suffixIcon: IconButton(
                icon: Icon(obscureText ? Icons.visibility_off : Icons.visibility),
                onPressed: togglePasswordVisibility,
              ),
              filled: true,
              fillColor: const Color(0xFFFFF1E0),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
            ),
          );
        },
      ),
    );
  }

  // 🧱 Email Field
  Widget _buildEmailField(String label) {
    return _buildField(label, controller: emailController);
  }

  // 🧾 File Upload Button
  final ImagePicker _picker = ImagePicker();
  Future<void> pickProfileImage() async {
    try {
      final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        profileImage = File(pickedFile.path);
      }
    } catch (e) {
      debugPrint("Error picking image: $e");
    }
  }

  Future<void> pickDocument({required bool isCertificate}) async{
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
      );
      if (result != null && result.files.single.path != null) {
        if (isCertificate) {
          certificateFile = File(result.files.single.path!);
        } else {
          facilityPhoto = File(result.files.single.path!);
        }
      }
    } catch (e) {
      debugPrint("Error picking document: $e");
    }
  }

  Widget _uploadButton(BuildContext context, String label, {required bool isCertificate}) {
    return ElevatedButton.icon(
      onPressed: () async {
        await pickDocument(isCertificate: isCertificate);
      },
      icon: const Icon(Icons.upload_file),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFF7B267),
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
    );
  }

  // 🧩 User Type Specific UI Builders
  List<Widget> getUserTypeSpecificFields(BuildContext context, String userType) {
    switch (userType) {
      case "Pet Parent":
        return [
          const Text("Add Your Pet Profiles", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          _petProfilesSection(context),
          _buildEmailField("Enter Email-Id"),
          _buildPasswordField("Enter Password", controller: passwordController),
          _buildPasswordField("Confirm Password", controller: confirmPasswordController),
        ];

      case "Accommodator":
        return [
          _buildField("Experience (in years)", controller: experienceController),
          _buildField("Available Slots", controller: availableSlotsController),
          _buildField("Available Services", controller: availableServicesController),
          _buildDropdownField("Can you provide food for pets?",
              selectedValue: provideFood, onChanged: (val) => provideFood = val),
          _buildDropdownField("Space available for accommodation",
              selectedValue: spaceAvailable, onChanged: (val) => spaceAvailable = val),
          _buildField("Max number of pets you can host", controller: maxPetsController),
          _buildDropdownField("AC available?",
              selectedValue: acAvailable, onChanged: (val) => acAvailable = val),
          _buildDropdownField("CCTV facility available",
              selectedValue: cctvAvailable, onChanged: (val) => cctvAvailable = val),
          _uploadButton(context, "Upload Facility Photo", isCertificate: false),
          _buildEmailField("Enter Email-Id"),
          _buildPasswordField("Enter Password", controller: passwordController),
          _buildPasswordField("Confirm Password", controller: confirmPasswordController),
        ];

      case "Pet Doctor":
        return [
          _buildField("Specialization", controller: specializationController),
          _buildField("Clinic Name", controller: clinicNameController),
          _buildField("Registration ID", controller: registrationIdController),
          _buildField("Years of Experience", controller: doctorExperienceController),
          _uploadButton(context, "Upload Degree Certificate", isCertificate: true),
          _buildEmailField("Enter Email-Id"),
          _buildPasswordField("Enter Password", controller: passwordController),
          _buildPasswordField("Confirm Password", controller: confirmPasswordController),
        ];

      case "Trainer":
        return [
          _buildField("Expertise Area", controller: expertiseController),
          _buildField("Years of Experience", controller: trainingExperienceController),
          _buildField("Training Style", controller: trainingStyleController),
          _buildField("Price per Session", controller: pricePerSessionController),
          _uploadButton(context, "Upload Training Certification", isCertificate: true),
          _buildEmailField("Enter Email-Id"),
          _buildPasswordField("Enter Password", controller: passwordController),
          _buildPasswordField("Confirm Password", controller: confirmPasswordController),
        ];

      default:
        return [];
    }
  }

  // 🐾 Pet Profile Section
  Widget _petProfilesSection(BuildContext context) {
    List<Map<String, dynamic>> pets = [];
    return SizedBox(
      height: 150,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: pets.isEmpty ? 1 : pets.length + 1,
        itemBuilder: (context, index) {
          if (pets.isEmpty || index == pets.length) {
            return GestureDetector(
              onTap: () => _showAddPetDialog(context),
              child: _petCircle(addNew: true),
            );
          }
          final pet = pets[index];
          return _petCircle(name: pet['name'], image: pet['image']);
        },
      ),
    );
  }

  // Add Pet Dialog
  void _showAddPetDialog(BuildContext context) {
    String? selectedPetType;
    String? selectedBreed;
    final Map<String, List<String>> breedOptions = {
      "Dog": ["Labrador", "Pug", "Bulldog"],
      "Cat": ["Persian", "Siamese"],
    };
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Pet Profile"),
        content: StatefulBuilder(
          builder: (context, setState) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: "Pet Type"),
                value: selectedPetType,
                items: breedOptions.keys
                    .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                    .toList(),
                onChanged: (val) {
                  setState(() {
                    selectedPetType = val;
                    selectedBreed = null;
                  });
                },
              ),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: "Breed"),
                value: selectedBreed,
                items: (selectedPetType != null
                        ? breedOptions[selectedPetType]!
                        : [])
                    .map((b) => DropdownMenuItem<String>(value: b, child: Text(b)))
                    .toList(),
                onChanged: (val) => setState(() => selectedBreed = val),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Pet ($selectedPetType - $selectedBreed) added!")),
              );
              Navigator.pop(context);
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  Widget _petCircle({String? name, String? image, bool addNew = false}) {
    return Column(
      children: [
        CircleAvatar(
          radius: 40,
          backgroundColor: addNew ? Colors.orangeAccent.withOpacity(0.3) : null,
          backgroundImage: addNew ? null : NetworkImage(image ?? ""),
          child: addNew ? const Icon(Icons.add, color: Colors.orange) : null,
        ),
        const SizedBox(height: 5),
        Text(addNew ? "Add Pet" : (name ?? "")),
      ],
    );
  }

  // 🔹 Cleanup
  void dispose() {
    nameController.dispose();
    usernameController.dispose();
    cityController.dispose();
    stateController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

    // Dispose other controllers
    experienceController.dispose();
    availableSlotsController.dispose();
    availableServicesController.dispose();
    maxPetsController.dispose();
    specializationController.dispose();
    clinicNameController.dispose();
    registrationIdController.dispose();
    doctorExperienceController.dispose();
    expertiseController.dispose();
    trainingExperienceController.dispose();
    trainingStyleController.dispose();
    pricePerSessionController.dispose();
  }
}
