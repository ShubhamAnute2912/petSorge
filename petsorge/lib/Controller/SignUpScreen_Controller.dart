import 'package:flutter/material.dart';

class SignUpController {
  // Step 1 controllers
  final TextEditingController nameController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController stateController = TextEditingController();

  // Dropdown
  final List<String> userTypes = ["Pet Parent", "Accommodator", "Pet Doctor", "Trainer"];
  String? selectedUserType;

  // Validate Step 1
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

  Map<String, String> getPart1Data() {
    return {
      "name": nameController.text,
      "username": usernameController.text,
      "city": cityController.text,
      "state": stateController.text,
      "userType": selectedUserType ?? "",
    };
  }

  // Step 2 – User type-specific fields
  List<Widget> getUserTypeSpecificFields(String userType) {
    switch (userType) {
      case "Pet Parent":
        return [
          _buildField("Pet Name"),
          _buildField("Pet Type"),
        ];
      case "Accommodator":
        return [
          _buildField("Experience (in years)"),
          _buildField("Available Slots"),
        ];
      case "Pet Doctor":
        return [
          _buildField("Specialization"),
          _buildField("Clinic Name"),
        ];
      case "Trainer":
        return [
          _buildField("Expertise Area"),
          _buildField("Years of Experience"),
        ];
      default:
        return [];
    }
  }

  Widget _buildField(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: TextField(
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

  // Submission logic
  void submitSignup(BuildContext context, Map<String, String> data, String userType) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Account created successfully for $userType!")),
    );

    Navigator.popUntil(context, (route) => route.isFirst);
  }

  void dispose() {
    nameController.dispose();
    usernameController.dispose();
    cityController.dispose();
    stateController.dispose();
  }
}