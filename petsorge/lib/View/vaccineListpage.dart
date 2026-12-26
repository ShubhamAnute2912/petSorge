import 'package:flutter/material.dart';

class VaccineListPage extends StatelessWidget {
  const VaccineListPage({super.key});

  final List<Map<String, String>> vaccines = const [
    {
      'name': 'Rabies',
      'info': 'Protects against fatal rabies virus transmitted through bites.',
      'age': 'First dose at 3 months, then yearly boosters.',
      'frequency': 'Every 12 months',
      'emoji': '🐶💉'
    },
    {
      'name': 'DHPP',
      'info': 'Prevents Distemper, Hepatitis, Parvo, and Parainfluenza.',
      'age': 'Start at 6-8 weeks, boosters every 3-4 weeks until 16 weeks.',
      'frequency': 'Every 1–3 years',
      'emoji': '🧬'
    },
    {
      'name': 'Leptospirosis',
      'info': 'Guards against infection from contaminated water or soil.',
      'age': 'Start at 12 weeks, booster after 3-4 weeks.',
      'frequency': 'Annually',
      'emoji': '💧'
    },
    {
      'name': 'Bordetella',
      'info': 'Prevents kennel cough, especially in social pets.',
      'age': 'Given at 8 weeks, booster every 6–12 months.',
      'frequency': 'Every 6–12 months',
      'emoji': '🏥'
    },
    {
      'name': 'Lyme Disease',
      'info': 'Protects against tick-borne Lyme infection.',
      'age': 'First dose at 12 weeks, booster after 3 weeks.',
      'frequency': 'Annually in tick-prone areas',
      'emoji': '🐜'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      appBar: AppBar(
        title: const Text("Select a Vaccine 💉"),
        backgroundColor: Colors.teal,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: vaccines.length,
        itemBuilder: (context, index) {
          final v = vaccines[index];
          return GestureDetector(
            onTap: () => Navigator.pop(context, v['name']), // 👈 Return vaccine name
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    colors: [Colors.teal.shade100, Colors.teal.shade50],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(v['emoji']!, style: const TextStyle(fontSize: 30)),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(v['name']!,
                              style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.teal)),
                          const SizedBox(height: 6),
                          Text(v['info']!,
                              style: const TextStyle(fontSize: 14, height: 1.3)),
                          const SizedBox(height: 8),
                          Text("📅 ${v['age']!}", style: const TextStyle(fontSize: 13)),
                          Text("⏰ Frequency: ${v['frequency']!}",
                              style: const TextStyle(fontSize: 13)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
<<<<<<< HEAD
}
=======
}
>>>>>>> 3b80193465eb74ae7a4d5e03e16e4fc770ecbf5a
