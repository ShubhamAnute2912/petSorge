import 'package:flutter/material.dart';
import '../Controller/SignUpScreen_Controller.dart';
import 'SignUpScreen_Part2_View.dart';

class SignUpPart1View extends StatefulWidget {
  const SignUpPart1View({super.key});

  @override
  State<SignUpPart1View> createState() => _SignUpPart1ViewState();
}

class _SignUpPart1ViewState extends State<SignUpPart1View> {
  final SignUpController _controller = SignUpController();

  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text(
          "Create Your Account",
          style: TextStyle(color: textColor, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTextField("Full Name", Icons.person, _controller.nameController),
            const SizedBox(height: 18),
            _buildTextField("Username", Icons.account_circle, _controller.usernameController),
            const SizedBox(height: 18),
            _buildTextField("City", Icons.location_city, _controller.cityController),
            const SizedBox(height: 18),
            _buildTextField("State", Icons.map_outlined, _controller.stateController),
            const SizedBox(height: 18),

            const Text(
              "Select User Type",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: textColor),
            ),
            const SizedBox(height: 8),

            DropdownButtonFormField<String>(
              decoration: InputDecoration(
                filled: true,
                fillColor: const Color(0xFFFFF1E0),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
              ),
              value: _controller.selectedUserType,
              items: _controller.userTypes
                  .map((type) => DropdownMenuItem(value: type, child: Text(type)))
                  .toList(),
              onChanged: (value) => setState(() => _controller.selectedUserType = value),
              icon: const Icon(Icons.arrow_drop_down_rounded, color: secondaryColor),
            ),

            const SizedBox(height: 35),

            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 15),
                ),
                onPressed: () {
                  if (_controller.isPart1Valid(context)) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SignUpPart2View(
                          userType: _controller.selectedUserType!,
                          userData: _controller.getPart1Data(),
                        ),
                      ),
                    );
                  }
                },
                child: const Text(
                  "Next",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, IconData icon, TextEditingController controller) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: secondaryColor),
        labelText: label,
        labelStyle: const TextStyle(color: textColor),
        filled: true,
        fillColor: const Color(0xFFFFF1E0),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
      ),
    );
  }
}