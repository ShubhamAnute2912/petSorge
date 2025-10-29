// // import 'package:flutter/material.dart';
// // import 'package:percent_indicator/percent_indicator.dart';
// // import 'package:charts_flutter/flutter.dart' as charts;

// // // Model for weight history
// // class WeightData {
// //   final String day;
// //   final double weight;
// //   const WeightData({required this.day, required this.weight});
// // }

// // class PetHealthMonitoringPage extends StatelessWidget {
// //   PetHealthMonitoringPage({super.key});

// //   // Sample weight data
// //   final List<WeightData> weightHistory = const [
// //     WeightData(day: 'Mon', weight: 5.0),
// //     WeightData(day: 'Tue', weight: 5.1),
// //     WeightData(day: 'Wed', weight: 5.2),
// //     WeightData(day: 'Thu', weight: 5.2),
// //     WeightData(day: 'Fri', weight: 5.3),
// //   ];

// //   // Sample BMI data
// //   final double weightKg = 5.2;
// //   final double heightM = 0.45; // approx height in meters
// //   double get bmi => weightKg / (heightM * heightM);

// //   @override
// //   Widget build(BuildContext context) {
// //     // Weight chart series
// //     List<charts.Series<WeightData, String>> weightSeries = [
// //       charts.Series(
// //         id: 'Weight',
// //         data: weightHistory,
// //         domainFn: (WeightData w, _) => w.day,
// //         measureFn: (WeightData w, _) => w.weight,
// //         colorFn: (_, __) => charts.MaterialPalette.blue.shadeDefault,
// //       )
// //     ];

// //     return Scaffold(
// //       backgroundColor: const Color(0xFFF8F5F0),
// //       appBar: AppBar(
// //         title: const Text("Pet Health Monitoring"),
// //         backgroundColor: const Color(0xFFF7B267),
// //         elevation: 0,
// //       ),
// //       body: SingleChildScrollView(
// //         padding: const EdgeInsets.all(16),
// //         child: Column(
// //           children: [
// //             // Profile Card
// //             _buildProfileCard(),

// //             const SizedBox(height: 20),

// //             // Activity / Goals Cards
// //             Wrap(
// //               spacing: 16,
// //               runSpacing: 16,
// //               children: [
// //                 _buildStatCard('Walks Today', '2', Icons.directions_walk,
// //                     Colors.green),
// //                 _buildStatCard(
// //                     'Playtime', '30 min', Icons.sports_kabaddi, Colors.orange),
// //                 _buildStatCard(
// //                     'Weekly Goal', '80%', Icons.flag, Colors.blue),
// //               ],
// //             ),
// //             const SizedBox(height: 20),

// //             // Nutrition & Hydration
// //             _buildSectionTitle('Nutrition & Hydration'),
// //             const SizedBox(height: 8),
// //             _buildProgressBar('Food Intake', 0.7, Colors.green),
// //             _buildProgressBar('Water Intake', 0.5, Colors.blue),
// //             const SizedBox(height: 20),

// //             // Weight History Chart
// //             _buildSectionTitle('Weight History'),
// //             SizedBox(
// //               height: 200,
// //               child: charts.BarChart(
// //                 weightSeries,
// //                 animate: true,
// //               ),
// //             ),
// //             const SizedBox(height: 20),

// //             // BMI Card
// //             _buildBmiCard(),

// //             const SizedBox(height: 20),

// //             // Vaccination & Medications
// //             _buildSectionTitle('Vaccination & Medications'),
// //             _buildLogItem('Rabies Vaccine', 'Completed'),
// //             _buildLogItem('Flea Treatment', 'Pending'),
// //             _buildLogItem('Vitamin Supplement', 'Completed'),
// //             const SizedBox(height: 20),

// //             // Grooming
// //             _buildSectionTitle('Grooming'),
// //             _buildLogItem('Last Bath', '3 days ago'),
// //             _buildLogItem('Next Grooming', '4 days'),
// //             const SizedBox(height: 20),

// //             // Mood & Behavior
// //             _buildSectionTitle('Mood & Behavior'),
// //             _buildLogItem('Today\'s Mood', 'Happy'),
// //             _buildLogItem('Behavior Notes', 'Very playful today'),

// //             const SizedBox(height: 30),

// //             Center(
// //               child: ElevatedButton(
// //                 onPressed: () {},
// //                 style: ElevatedButton.styleFrom(
// //                   backgroundColor: const Color(0xFFF7B267),
// //                   padding: const EdgeInsets.symmetric(
// //                       horizontal: 50, vertical: 16),
// //                   shape: RoundedRectangleBorder(
// //                       borderRadius: BorderRadius.circular(12)),
// //                 ),
// //                 child: const Text('Add New Measurement'),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   // Pet Profile Card
// //   Widget _buildProfileCard() {
// //     return Card(
// //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
// //       elevation: 4,
// //       color: Colors.white,
// //       child: Padding(
// //         padding: const EdgeInsets.all(16),
// //         child: Row(
// //           children: [
// //             const CircleAvatar(
// //               radius: 45,
// //               backgroundImage: AssetImage('assets/pet_avatar.png'),
// //             ),
// //             const SizedBox(width: 16),
// //             Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: const [
// //                 Text('Buddy',
// //                     style:
// //                         TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
// //                 SizedBox(height: 4),
// //                 Text('Age: 2 years'),
// //                 Text('Breed: Labrador'),
// //               ],
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   // Stats Cards
// //   Widget _buildStatCard(String title, String value, IconData icon, Color color) {
// //     return Container(
// //       width: 110,
// //       padding: const EdgeInsets.all(12),
// //       decoration: BoxDecoration(
// //         color: color.withOpacity(0.1),
// //         borderRadius: BorderRadius.circular(12),
// //       ),
// //       child: Column(
// //         children: [
// //           Icon(icon, color: color, size: 28),
// //           const SizedBox(height: 8),
// //           Text(value,
// //               style: TextStyle(fontWeight: FontWeight.bold, color: color)),
// //           const SizedBox(height: 4),
// //           Text(title, style: const TextStyle(fontSize: 12)),
// //         ],
// //       ),
// //     );
// //   }

// //   // Progress Bar
// //   Widget _buildProgressBar(String label, double value, Color color) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(vertical: 6),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Text('$label: ${(value * 100).toInt()}%'),
// //           const SizedBox(height: 4),
// //           LinearPercentIndicator(
// //             lineHeight: 10,
// //             percent: value,
// //             backgroundColor: color.withOpacity(0.2),
// //             progressColor: color,
// //             barRadius: const Radius.circular(5),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   // Section Title
// //   Widget _buildSectionTitle(String title) {
// //     return Align(
// //       alignment: Alignment.centerLeft,
// //       child: Text(title,
// //           style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //     );
// //   }

// //   // Logs
// //   Widget _buildLogItem(String name, String status) {
// //     return ListTile(
// //       contentPadding: EdgeInsets.zero,
// //       title: Text(name),
// //       trailing: Text(
// //         status,
// //         style: TextStyle(
// //             color: status == 'Completed' || status == 'Happy'
// //                 ? Colors.green
// //                 : Colors.orange),
// //       ),
// //     );
// //   }

// //   // BMI Card
// //   Widget _buildBmiCard() {
// //     final double bmiValue = weightKg / (heightM * heightM);
// //     String bmiStatus;
// //     Color color;

// //     if (bmiValue < 15) {
// //       bmiStatus = "Underweight";
// //       color = Colors.orange;
// //     } else if (bmiValue < 25) {
// //       bmiStatus = "Healthy";
// //       color = Colors.green;
// //     } else {
// //       bmiStatus = "Overweight";
// //       color = Colors.red;
// //     }

// //     return Card(
// //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
// //       color: Colors.white,
// //       elevation: 4,
// //       child: Padding(
// //         padding: const EdgeInsets.all(16),
// //         child: Row(
// //           children: [
// //             CircularPercentIndicator(
// //               radius: 50,
// //               lineWidth: 10,
// //               percent: (bmiValue / 30).clamp(0, 1),
// //               center: Text(bmiValue.toStringAsFixed(1),
// //                   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
// //               progressColor: color,
// //               backgroundColor: color.withOpacity(0.2),
// //             ),
// //             const SizedBox(width: 16),
// //             Text(
// //               bmiStatus,
// //               style: TextStyle(
// //                   fontSize: 18,
// //                   fontWeight: FontWeight.bold,
// //                   color: color),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
// import 'package:flutter/material.dart';
// import 'package:percent_indicator/percent_indicator.dart';
// import 'package:fl_chart/f




// class WeightData {
//   final String day;
//   final double weight;
//   WeightData({required this.day, required this.weight});
// }

// class PetModel {
//   String name;
//   String breed;
//   int age;
//   double heightM;
//   double weightKg;
//   String image;
//   List<WeightData> weightHistory;
//   List<Map<String, String>> vaccineData;
//   List<Map<String, String>> groomingData;
//   List<Map<String, String>> moodData;

//   PetModel({
//     required this.name,
//     required this.breed,
//     required this.age,
//     required this.heightM,
//     required this.weightKg,
//     required this.image,
//     required this.weightHistory,
//     required this.vaccineData,
//     required this.groomingData,
//     required this.moodData,
//   });

//   double get bmi => weightKg / (heightM * heightM);
// }

// class PetHealthMonitoringPage extends StatefulWidget {
//   final PetModel pet;
//   const PetHealthMonitoringPage({super.key, required this.pet});

//   @override
//   State<PetHealthMonitoringPage> createState() => _PetHealthMonitoringPageState();
// }

// class _PetHealthMonitoringPageState extends State<PetHealthMonitoringPage> {
//   final weightController = TextEditingController();
//   final dayController = TextEditingController();
//   final vaccineNameController = TextEditingController();
//   final vaccineStatusController = TextEditingController();
//   final groomingNameController = TextEditingController();
//   final groomingStatusController = TextEditingController();
//   final moodNameController = TextEditingController();
//   final moodStatusController = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     PetModel pet = widget.pet;

//     List<charts.Series<WeightData, String>> weightSeries = [
//       charts.Series(
//         id: 'Weight',
//         data: pet.weightHistory,
//         domainFn: (WeightData w, _) => w.day,
//         measureFn: (WeightData w, _) => w.weight,
//         colorFn: (_, __) => charts.MaterialPalette.blue.shadeDefault,
//       )
//     ];

//     return Scaffold(
//       backgroundColor: const Color(0xFFF8F5F0),
//       appBar: AppBar(
//         title: Text("${pet.name} Health"),
//         backgroundColor: const Color(0xFFF7B267),
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             _buildProfileCard(pet),
//             const SizedBox(height: 20),

//             _buildSectionTitle('Add Weight Update'),
//             _buildWeightInput(),
//             const SizedBox(height: 10),

//             _buildSectionTitle('Weight History'),
//             SizedBox(height: 200, child: charts.BarChart(weightSeries, animate: true)),
//             const SizedBox(height: 20),

//             _buildBmiCard(pet),
//             const SizedBox(height: 20),

//             _buildSectionTitle('Add Vaccination'),
//             _buildVaccineInput(),
//             ...pet.vaccineData.map((item) => _buildLogItem(item['name']!, item['status']!)),
//             const SizedBox(height: 20),

//             _buildSectionTitle('Add Grooming'),
//             _buildGroomingInput(),
//             ...pet.groomingData.map((item) => _buildLogItem(item['name']!, item['status']!)),
//             const SizedBox(height: 20),

//             _buildSectionTitle('Add Mood Update'),
//             _buildMoodInput(),
//             ...pet.moodData.map((item) => _buildLogItem(item['name']!, item['status']!)),
//           ],
//         ),
//       ),
//     );
//   }

//   // ✅ UI Builders Below

//   Widget _buildProfileCard(PetModel pet) {
//     return Card(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       elevation: 4,
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Row(
//           children: [
//             CircleAvatar(radius: 45, backgroundImage: AssetImage(pet.image)),
//             const SizedBox(width: 16),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(pet.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
//                 Text("Age: ${pet.age} years"),
//                 Text("Breed: ${pet.breed}"),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildWeightInput() {
//     return Row(
//       children: [
//         Expanded(
//           child: TextField(
//             controller: dayController,
//             decoration: const InputDecoration(hintText: "Day"),
//           ),
//         ),
//         const SizedBox(width: 10),
//         Expanded(
//           child: TextField(
//             controller: weightController,
//             decoration: const InputDecoration(hintText: "Weight (kg)"),
//             keyboardType: TextInputType.number,
//           ),
//         ),
//         IconButton(
//           icon: const Icon(Icons.add),
//           onPressed: () {
//             setState(() {
//               widget.pet.weightHistory.add(
//                 WeightData(
//                   day: dayController.text,
//                   weight: double.tryParse(weightController.text) ?? 0,
//                 ),
//               );
//               weightController.clear();
//               dayController.clear();
//             });
//           },
//         )
//       ],
//     );
//   }

//   Widget _buildVaccineInput() {
//     return Row(
//       children: [
//         Expanded(
//           child: TextField(
//             controller: vaccineNameController,
//             decoration: const InputDecoration(hintText: "Vaccine Name"),
//           ),
//         ),
//         Expanded(
//           child: TextField(
//             controller: vaccineStatusController,
//             decoration: const InputDecoration(hintText: "Status"),
//           ),
//         ),
//         IconButton(
//           icon: const Icon(Icons.add),
//           onPressed: () {
//             setState(() {
//               widget.pet.vaccineData.add({
//                 "name": vaccineNameController.text,
//                 "status": vaccineStatusController.text,
//               });
//               vaccineNameController.clear();
//               vaccineStatusController.clear();
//             });
//           },
//         )
//       ],
//     );
//   }

//   Widget _buildGroomingInput() {
//     return Row(
//       children: [
//         Expanded(
//           child: TextField(
//             controller: groomingNameController,
//             decoration: const InputDecoration(hintText: "Grooming Task"),
//           ),
//         ),
//         Expanded(
//           child: TextField(
//             controller: groomingStatusController,
//             decoration: const InputDecoration(hintText: "Status"),
//           ),
//         ),
//         IconButton(
//           icon: const Icon(Icons.add),
//           onPressed: () {
//             setState(() {
//               widget.pet.groomingData.add({
//                 "name": groomingNameController.text,
//                 "status": groomingStatusController.text,
//               });
//               groomingNameController.clear();
//               groomingStatusController.clear();
//             });
//           },
//         )
//       ],
//     );
//   }

//   Widget _buildMoodInput() {
//     return Row(
//       children: [
//         Expanded(
//           child: TextField(
//             controller: moodNameController,
//             decoration: const InputDecoration(hintText: "Mood Type"),
//           ),
//         ),
//         Expanded(
//           child: TextField(
//             controller: moodStatusController,
//             decoration: const InputDecoration(hintText: "Status"),
//           ),
//         ),
//         IconButton(
//           icon: const Icon(Icons.add),
//           onPressed: () {
//             setState(() {
//               widget.pet.moodData.add({
//                 "name": moodNameController.text,
//                 "status": moodStatusController.text,
//               });
//               moodNameController.clear();
//               moodStatusController.clear();
//             });
//           },
//         )
//       ],
//     );
//   }

//   Widget _buildLogItem(String name, String status) {
//     return ListTile(
//       title: Text(name),
//       trailing: Text(status),
//     );
//   }

//   Widget _buildSectionTitle(String title) => Align(
//         alignment: Alignment.centerLeft,
//         child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//       );

//   Widget _buildBmiCard(PetModel pet) {
//     final bmi = pet.bmi;
//     String status;
//     Color color;

//     if (bmi < 15) { status = "Underweight"; color = Colors.orange; }
//     else if (bmi < 25) { status = "Healthy"; color = Colors.green; }
//     else { status = "Overweight"; color = Colors.red; }

//     return Card(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       elevation: 4,
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Row(
//           children: [
//             CircularPercentIndicator(
//               radius: 50,
//               lineWidth: 10,
//               percent: (bmi / 30).clamp(0.0, 1.0),
//               center: Text(bmi.toStringAsFixed(1)),
//               progressColor: color,
//               backgroundColor: color.withOpacity(0.2),
//             ),
//             const SizedBox(width: 16),
//             Text(status, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
//           ],
//         ),
//       ),
//     );
//   }
// }

