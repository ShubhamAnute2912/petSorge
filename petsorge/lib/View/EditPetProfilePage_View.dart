import 'package:flutter/material.dart';

class EditPetProfilePage extends StatefulWidget {
  final String petName;
  const EditPetProfilePage({super.key, required this.petName});

  @override
  State<EditPetProfilePage> createState() => _EditPetProfilePageState();
}

class _EditPetProfilePageState extends State<EditPetProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _petNameController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();
  DateTime? selectedDate;

  static const Color primaryColor = Color.fromARGB(255, 213, 167, 117);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);

  @override
  void initState() {
    super.initState();
    _petNameController.text = widget.petName;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text("Edit Pet Profile",
            style: TextStyle(color: textColor, fontWeight: FontWeight.w600)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: textColor),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Center(
                child: Stack(
                  children: [
                    const CircleAvatar(
                      radius: 50,
                      backgroundColor: secondaryColor,
                      child: Icon(Icons.pets, color: Colors.white, size: 50),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 4,
                      child: CircleAvatar(
                        radius: 15,
                        backgroundColor: primaryColor,
                        child:
                            const Icon(Icons.edit, color: Colors.white, size: 16),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),

              _buildTextField("Enter Pet Name", _petNameController),
              _buildDropdown("Choose Pet Type", ["Dog", "Cat", "Bird"]),
              _buildDropdown("Choose Pet Breed",
                  ["Labrador", "Persian", "Bulldog", "Parrot"]),
              _buildDatePicker(context),
              _buildDropdown("Choose Pet Gender", ["Male", "Female"]),
              _buildTextField("Enter Pet Weight (kg)", _weightController),
              _buildDropdown(
                  "Add Food Preference", ["Vegetarian", "Non-Vegetarian", "Mixed"]),

              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Pet Profile Saved")),
                    );
                    Navigator.pop(context);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  padding:
                      const EdgeInsets.symmetric(vertical: 14, horizontal: 40),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text("Save",
                    style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String hint, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.grey),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          filled: true,
          fillColor: const Color(0xFFFFF1E0),
        ),
      ),
    );
  }

  Widget _buildDropdown(String title, List<String> items) {
    String? selectedValue;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: DropdownButtonFormField<String>(
        decoration: InputDecoration(
          hintText: title,
          hintStyle: const TextStyle(color: Colors.grey),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          filled: true,
          fillColor: const Color(0xFFFFF1E0),
        ),
        items:
            items.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
        onChanged: (value) => selectedValue = value,
      ),
    );
  }

  Widget _buildDatePicker(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: InkWell(
        onTap: () async {
          final picked = await showDatePicker(
            context: context,
            initialDate: DateTime(2020),
            firstDate: DateTime(2000),
            lastDate: DateTime.now(),
          );
          if (picked != null) setState(() => selectedDate = picked);
        },
        child: InputDecorator(
          decoration: InputDecoration(
            hintText: "Add Pet Birthday",
            hintStyle: const TextStyle(color: Colors.grey),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            filled: true,
            fillColor: const Color(0xFFFFF1E0),
            suffixIcon: const Icon(Icons.calendar_today, color: secondaryColor),
          ),
          child: Text(
            selectedDate == null
                ? "Select Date"
                : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
            style: const TextStyle(color: textColor),
          ),
        ),
      ),
    );
  }
}
