import 'package:flutter/material.dart';
import 'package:superx/Model/fetchAccommodatorList.dart';

class BookingFormScreen extends StatefulWidget {
  final fetchAccommodatorList accommodator;
  final String selectedDay;
  final String selectedTime;

  const BookingFormScreen({
    super.key,
    required this.accommodator,
    required this.selectedDay,
    required this.selectedTime,
  });

  @override
  State<BookingFormScreen> createState() => _BookingFormScreenState();
}

class _BookingFormScreenState extends State<BookingFormScreen> {
  static const Color primaryColor = Color(0xFFF7B267); // Warm Apricot
  static const Color secondaryColor = Color(0xFFDAB49D); // Light Brown
  static const Color backgroundColor = Color(0xFFFFF8F0); // Soft background
  static const Color textColor = Color(0xFF3A3A3A);

  // --- Controllers (All separated, Firebase-ready) ---
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _petNameController = TextEditingController();
  final TextEditingController _petDescriptionController = TextEditingController();
  final TextEditingController _cardController = TextEditingController();
  final TextEditingController _upiController = TextEditingController();

  @override
  void dispose() {
    // Clean up controllers
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _petNameController.dispose();
    _petDescriptionController.dispose();
    _cardController.dispose();
    _upiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 0,
        title: const Text(
          "Confirm Booking",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 4,
                offset: const Offset(0, 2),
              )
            ],
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _sectionTitle("Stay Details"),
              const SizedBox(height: 8),
              _detailRow("Accommodation", widget.accommodator.name),
              _detailRow("Type", widget.accommodator.type),
              _detailRow("Selected Day", widget.selectedDay),
              _detailRow("Selected Time", widget.selectedTime),
              const SizedBox(height: 20),

              // --- Guest Details ---
              _sectionTitle("Guest Details"),
              const SizedBox(height: 10),
              TextFormField(
                controller: _nameController,
                decoration: _inputDecoration("Full Name"),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _emailController,
                decoration: _inputDecoration("Email"),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _phoneController,
                decoration: _inputDecoration("Phone Number"),
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _addressController,
                decoration: _inputDecoration("Address"),
                maxLines: 2,
              ),
              const SizedBox(height: 20),

              // --- Pet Details ---
              _sectionTitle("Pet Details"),
              const SizedBox(height: 10),
              TextFormField(
                controller: _petNameController,
                decoration: _inputDecoration("Pet Name"),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _petDescriptionController,
                decoration: _inputDecoration("Pet Description (Breed, Age, Behavior, etc.)"),
                maxLines: 3,
              ),
              const SizedBox(height: 20),

              // --- Payment Details ---
              _sectionTitle("Payment Details"),
              const SizedBox(height: 10),
              TextFormField(
                controller: _cardController,
                decoration: _inputDecoration("Card Number"),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _upiController,
                decoration: _inputDecoration("UPI ID (optional)"),
              ),
              const SizedBox(height: 24),

<<<<<<< HEAD
              //_priceSummary(widget.accommodator.pricePerNight),
=======
              _priceSummary(widget.accommodator.pricePerNight),
>>>>>>> 440a3536ca9d68d71b6fa06d409281a416adf94c
              const SizedBox(height: 20),

              // --- Confirm Button ---
              ElevatedButton(
                onPressed: _confirmBooking,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text("Confirm & Pay"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- Helper Widgets ---
  InputDecoration _inputDecoration(String hint) => InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: backgroundColor,
        contentPadding:
            const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: secondaryColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryColor, width: 2),
        ),
      );

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: textColor)),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) => Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: textColor,
        ),
      );

  Widget _priceSummary(double price) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Total Payable",
              style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
            ),
            Text(
              "₹${price.toStringAsFixed(2)}",
              style: const TextStyle(
                color: primaryColor,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      );

  // --- Booking Confirmation ---
  void _confirmBooking() {
    if (_nameController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _phoneController.text.isEmpty ||
        _petNameController.text.isEmpty ||
        _petDescriptionController.text.isEmpty ||
        _cardController.text.isEmpty) {
<<<<<<< HEAD

          
=======
>>>>>>> 440a3536ca9d68d71b6fa06d409281a416adf94c
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all required fields")),
      );
      return;
    }

    // 🔥 Later you’ll add Firebase save logic here
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "Booking confirmed for ${_petNameController.text}! 🐾",
        ),
      ),
    );

    Navigator.pop(context);
  }
}