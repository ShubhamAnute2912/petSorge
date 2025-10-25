import 'package:flutter/material.dart';
import '../Model/accommodator.dart';

class BookingFormScreen extends StatefulWidget {
  final Accommodator accommodator;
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

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _cardController = TextEditingController();
  final _upiController = TextEditingController();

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
              BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))
            ],
          ),
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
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

                _sectionTitle("Payment Details"),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _nameController,
                  decoration: _inputDecoration("Name on Card"),
                  validator: (v) => v!.isEmpty ? "Please enter name" : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _cardController,
                  decoration: _inputDecoration("Card Number"),
                  keyboardType: TextInputType.number,
                  validator: (v) => v!.isEmpty ? "Enter valid card number" : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _upiController,
                  decoration: _inputDecoration("UPI ID (optional)"),
                ),
                const SizedBox(height: 24),

                _priceSummary(widget.accommodator.pricePerNight),
                const SizedBox(height: 20),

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
      ),
    );
  }

  Widget _inputDecorationLabel(String text) => Text(
        text,
        style: const TextStyle(color: textColor, fontWeight: FontWeight.bold),
      );

  InputDecoration _inputDecoration(String hint) => InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: backgroundColor,
        contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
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
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, color: primaryColor)),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: textColor),
    );
  }

  Widget _priceSummary(double price) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text("Total Payable", style: TextStyle(color: textColor, fontWeight: FontWeight.bold)),
          Text("₹${price.toStringAsFixed(2)}",
              style: const TextStyle(color: primaryColor, fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  void _confirmBooking() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Booking confirmed successfully!")),
      );
      Navigator.pop(context);
    }
  }
}
