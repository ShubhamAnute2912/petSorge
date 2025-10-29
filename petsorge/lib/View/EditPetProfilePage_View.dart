// import 'package:flutter/material.dart';

// class EditPetProfilePage extends StatefulWidget {
//   final String petName;
//   const EditPetProfilePage({super.key, required this.petName});

//   @override
//   State<EditPetProfilePage> createState() => _EditPetProfilePageState();
// }

// class _EditPetProfilePageState extends State<EditPetProfilePage> {
//   final _formKey = GlobalKey<FormState>();

//   // 🔹 Independent controllers
//   final TextEditingController _petNameController = TextEditingController();
//   final TextEditingController _weightController = TextEditingController();

//   // 🔹 Independent dropdown variables
//   String? _selectedPetType;
//   String? _selectedBreed;
//   String? _selectedGender;
//   String? _selectedFoodPref;

//   // 🔹 Date variable
//   DateTime? selectedDate;

//   static const Color primaryColor = Color.fromARGB(255, 213, 167, 117);
//   static const Color secondaryColor = Color(0xFFDAB49D);
//   static const Color backgroundColor = Color(0xFFFFF8F0);
//   static const Color textColor = Color(0xFF3A3A3A);

//     // 🔹 Pet dropdown options
//   final List<String> petTypes = ["Dog", "Cat", "Bird","Fish"];

//   //final List<String> petBreeds = ["Labrador", "Persian", "Bulldog", "Parrot"];
//   final List<String> fishBreeds= ["Angelfish",
//   "Arowana",
//   "Betta (Siamese Fighting Fish)",
//   "Black Moor Goldfish",
//   "Clownfish",
//   "Corydoras Catfish",
//   "Discus",
//   "Dwarf Gourami",
//   "Fantail Goldfish",
//   "Flowerhorn Cichlid",
//   "GloFish",
//   "Goldfish",
//   "Guppy",
//   "Koi",
//   "Molly",
//   "Neon Tetra",
//   "Oscar",
//   "Platy",
//   "Rainbowfish",
//   "Ram Cichlid",
//   "Swordtail",
//   "Tiger Barb",
//   "Tetra",
//   "Zebra Danio",];
//   final List<String> birdBreeds = ["African Grey Parrot",
//   "Alexandrine Parakeet",
//   "Budgerigar (Budgie)",
//   "Canary",
//   "Cockatiel",
//   "Cockatoo",
//   "Conure",
//   "Eclectus Parrot",
//   "Finch",
//   "Fischer’s Lovebird",
//   "Green-Cheeked Conure",
//   "Hahn’s Macaw",
//   "Hyacinth Macaw",
//   "Indian Ringneck Parakeet",
//   "Jardine’s Parrot",
//   "Kakariki Parakeet",
//   "Lory",
//   "Lovebird",
//   "Macaw",
//   "Monk Parakeet (Quaker Parrot)",
//   "Parakeet",
//   "Parrotlet",
//   "Pionus Parrot",
//   "Plum-Headed Parakeet",
//   "Rosella",
//   "Senegal Parrot",
//   "Society Finch",
//   "Sun Conure",
//   "Yellow-Naped Amazon Parrot",
// ];
//   final List<String> dogBreeds = ["Afghan Hound",
//   "Akita",
//   "Alaskan Malamute",
//   "American Eskimo Dog",
//   "American Foxhound",
//   "Australian Shepherd",
//   "Bakharwal Dog",
//   "Basenji",
//   "Basset Hound",
//   "Beagle",
//   "Belgian Malinois",
//   "Belgian Tervuren",
//   "Bichon Frise",
//   "Bloodhound",
//   "Border Collie",
//   "Borzoi",
//   "Boston Terrier",
//   "Boxer",
//   "Bull Terrier",
//   "Bulldog",
//   "Bullmastiff",
//   "Bully Kutta (Indian Mastiff)",
//   "Cane Corso",
//   "Cavalier King Charles Spaniel",
//   "Chihuahua",
//   "Chinese Crested",
//   "Chippiparai",
//   "Chow Chow",
//   "Cocker Spaniel",
//   "Collie",
//   "Combai",
//   "Dachshund",
//   "Dalmatian",
//   "Doberman Pinscher",
//   "English Cocker Spaniel",
//   "English Springer Spaniel",
//   "French Bulldog",
//   "Gaddi Kutta (Himalayan Sheepdog)",
//   "German Shepherd",
//   "Golden Retriever",
//   "Great Dane",
//   "Great Pyrenees",
//   "Greyhound",
//   "Havanese",
//   "Himalayan Mastiff",
//   "Indian Pariah Dog",
//   "Irish Setter",
//   "Jack Russell Terrier",
//   "Jonangi",
//   "Kanni",
//   "Keeshond",
//   "Labrador Retriever",
//   "Lhasa Apso",
//   "Maltese",
//   "Miniature Pinscher",
//   "Miniature Schnauzer",
//   "Mudhol Hound (Caravan Hound)",
//   "Neapolitan Mastiff",
//   "Newfoundland",
//   "Norwegian Elkhound",
//   "Papillon",
//   "Pandikona",
//   "Pekingese",
//   "Pitt Bull Terrier",
//   "Pointer",
//   "Pomeranian",
//   "Poodle",
//   "Pug",
//   "Rajapalayam",
//   "Rampur Greyhound",
//   "Rhodesian Ridgeback",
//   "Rottweiler",
//   "Saint Bernard",
//   "Saluki",
//   "Samoyed",
//   "Scottish Terrier",
//   "Shiba Inu",
//   "Shih Tzu",
//   "Siberian Husky",
//   "Staffordshire Bull Terrier",
//   "Tibetan Mastiff",
//   "Tibetan Spaniel",
//   "Toy Poodle",
//   "Vikhan Sheepdog",
//   "Weimaraner",
//   "Whippet",
//   "Yorkshire Terrier",];

//   final List<String> catBreeds = ["Abyssinian",  "Aegean",  "American Bobtail",  "American Curl",  "American Shorthair", "American Wirehair",  "Aphrodite Giant",
//   "Arabian Mau",
//   "Asian",
//   "Asian Semi-longhair",
//   "Australian Mist",
//   "Balinese",
//   "Bambino",
//   "Bengal",
//   "Birman",
//   "Bombay",
//   "Brazilian Shorthair",
//   "British Longhair",
//   "British Shorthair",
//   "Burmese",
//   "Burmilla",
//   "California Spangled",
//   "Chantilly-Tiffany",
//   "Chartreux",
//   "Chausie",
//   "Cheetoh",
//   "Colorpoint Shorthair",
//   "Cornish Rex",
//   "Cymric",
//   "Cyprus Cat",
//   "Devon Rex",
//   "Donskoy",
//   "Dragon Li",
//   "Egyptian Mau",
//   "European Burmese",
//   "Exotic Shorthair",
//   "Foldex Cat",
//   "German Rex",
//   "Havana Brown",
//   "Himalayan",
//   "Indian Billi (Indian Domestic Cat)",
//   "Japanese Bobtail",
//   "Javanese",
//   "Khao Manee",
//   "Korat",
//   "Korean Bobtail",
//   "Kurilian Bobtail",
//   "LaPerm",
//   "Lykoi",
//   "Maine Coon",
//   "Manx",
//   "Mekong Bobtail",
//   "Minskin",
//   "Munchkin",
//   "Nebelung",
//   "Norwegian Forest Cat",
//   "Ocicat",
//   "Ojos Azules",
//   "Oriental Longhair",
//   "Oriental Shorthair",
//   "Persian",
//   "Peterbald",
//   "Pixie-bob",
//   "Ragamuffin",
//   "Ragdoll",
//   "Russian Blue",
//   "Savannah",
//   "Scottish Fold",
//   "Selkirk Rex",
//   "Serengeti",
//   "Siamese",
//   "Siberian",
//   "Singapura",
//   "Snowshoe",
//   "Sokoke",
//   "Somali",
//   "Sphynx",
//   "Thai Cat",
//   "Tonkinese",
//   "Toyger",
//   "Turkish Angora",
//   "Turkish Van",
//   "Ukrainian Levkoy",
// ];
//   final List<String> genders = ["Male", "Female"];
//   final List<String> foodPrefs = ["Vegetarian", "Non-Vegetarian", "Mixed"];

//   @override
//   void initState() {
//     super.initState();
//     _petNameController.text = widget.petName;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: backgroundColor,
//       appBar: AppBar(
//         title: const Text(
//           "Edit Pet Profile",
//           style: TextStyle(color: textColor, fontWeight: FontWeight.w600),
//         ),
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         iconTheme: const IconThemeData(color: textColor),
//         centerTitle: true,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(18),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: [
//               // 🐾 Pet Avatar
//               Center(
//                 child: Stack(
//                   children: [
//                     const CircleAvatar(
//                       radius: 50,
//                       backgroundColor: secondaryColor,
//                       child: Icon(Icons.pets, color: Colors.white, size: 50),
//                     ),
//                     Positioned(
//                       bottom: 0,
//                       right: 4,
//                       child: CircleAvatar(
//                         radius: 15,
//                         backgroundColor: primaryColor,
//                         child: const Icon(Icons.edit,
//                             color: Colors.white, size: 16),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 25),

//               // 🐶 Pet Name
//               Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 8),
//                 child: TextFormField(
//                   controller: _petNameController,
//                   decoration: InputDecoration(
//                     hintText: "Enter Pet Name",
//                     hintStyle: const TextStyle(color: Colors.grey),
//                     border:
//                         OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//                     filled: true,
//                     fillColor: const Color(0xFFFFF1E0),
//                   ),
//                 ),
//               ),

//               // 🐕 Pet Type
//               Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 8),
//                 child: DropdownButtonFormField<String>(
//                   decoration: InputDecoration(
//                     hintText: "Choose Pet Type",
//                     hintStyle: const TextStyle(color: Colors.grey),
//                     border:
//                         OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//                     filled: true,
//                     fillColor: const Color(0xFFFFF1E0),
//                   ),
//                   value: _selectedPetType,
//                   items: petTypes
//                       .map((type) => DropdownMenuItem(
//                             value: type,
//                             child: Text(type),
//                           ))
//                       .toList(),
//                   onChanged: (value) => setState(() => _selectedPetType = value),
//                 ),
//               ),

//               // 🐩 Pet Breed
//               Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 8),
//                 child: DropdownButtonFormField<String>(
//                   decoration: InputDecoration(
//                     hintText: "Choose Pet Breed",
//                     hintStyle: const TextStyle(color: Colors.grey),
//                     border:
//                         OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//                     filled: true,
//                     fillColor: const Color(0xFFFFF1E0),
//                   ),
//                   value: _selectedBreed,
//                  items: (_selectedPetType == "Dog"? dogBreeds: _selectedPetType == "Cat"
//                   ? catBreeds: _selectedPetType == "Bird"
//                   ? birdBreeds : _selectedPetType == "Fish"
//                   ? fishBreeds: []).map((b) => DropdownMenuItem<String>(value: b, child: Text(b))).toList(),
//                   onChanged: (value) => setState(() => _selectedBreed = value),
//                 ),
//               ),

//               // 🎂 Pet Birthday
//               Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 8),
//                 child: InkWell(
//                   onTap: () async {
//                     final picked = await showDatePicker(
//                       context: context,
//                       initialDate: DateTime(2020),
//                       firstDate: DateTime(2000),
//                       lastDate: DateTime.now(),
//                     );
//                     if (picked != null) {
//                       setState(() => selectedDate = picked);
//                     }
//                   },
//                   child: InputDecorator(
//                     decoration: InputDecoration(
//                       hintText: "Add Pet Birthday",
//                       hintStyle: const TextStyle(color: Colors.grey),
//                       border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12)),
//                       filled: true,
//                       fillColor: const Color(0xFFFFF1E0),
//                       suffixIcon: const Icon(Icons.calendar_today,
//                           color: secondaryColor),
//                     ),
//                     child: Text(
//                       selectedDate == null
//                           ? "Select Date"
//                           : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
//                       style: const TextStyle(color: textColor),
//                     ),
//                   ),
//                 ),
//               ),

//               // ♂️ Gender
//               Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 8),
//                 child: DropdownButtonFormField<String>(
//                   decoration: InputDecoration(
//                     hintText: "Choose Pet Gender",
//                     hintStyle: const TextStyle(color: Colors.grey),
//                     border:
//                         OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//                     filled: true,
//                     fillColor: const Color(0xFFFFF1E0),
//                   ),
//                   value: _selectedGender,
//                   items: ["Male", "Female"]
//                       .map((item) =>
//                           DropdownMenuItem(value: item, child: Text(item)))
//                       .toList(),
//                   onChanged: (value) => setState(() => _selectedGender = value),
//                 ),
//               ),

//               // ⚖️ Weight
//               Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 8),
//                 child: TextFormField(
//                   controller: _weightController,
//                   keyboardType: TextInputType.number,
//                   decoration: InputDecoration(
//                     hintText: "Enter Pet Weight (kg)",
//                     hintStyle: const TextStyle(color: Colors.grey),
//                     border:
//                         OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//                     filled: true,
//                     fillColor: const Color(0xFFFFF1E0),
//                   ),
//                 ),
//               ),

//               // 🍗 Food Preference
//               Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 8),
//                 child: DropdownButtonFormField<String>(
//                   decoration: InputDecoration(
//                     hintText: "Add Food Preference",
//                     hintStyle: const TextStyle(color: Colors.grey),
//                     border:
//                         OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//                     filled: true,
//                     fillColor: const Color(0xFFFFF1E0),
//                   ),
//                   value: _selectedFoodPref,
//                   items: ["Vegetarian", "Non-Vegetarian", "Mixed"]
//                       .map((item) =>
//                           DropdownMenuItem(value: item, child: Text(item)))
//                       .toList(),
//                   onChanged: (value) => setState(() => _selectedFoodPref = value),
//                 ),
//               ),

//               const SizedBox(height: 30),

//               // 💾 Save Button
//               ElevatedButton(
//                 onPressed: () {
//                   if (_formKey.currentState!.validate()) {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       const SnackBar(content: Text("Pet Profile Saved")),
//                     );
//                     Navigator.pop(context);
//                   }
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: primaryColor,
//                   padding:
//                       const EdgeInsets.symmetric(vertical: 14, horizontal: 40),
//                   shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12)),
//                 ),
//                 child: const Text("Save",
//                     style: TextStyle(color: Colors.white, fontSize: 16)),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../Model/petProfilePage_model.dart';
import '../Controller/PetParentProfilePage_Controller.dart';

class EditPetProfilePage extends StatefulWidget {
  final String parentId;
  final String? petId; // ✅ null when adding a new pet
  final PetModel? existingPet; // ✅ prefill for editing

  const EditPetProfilePage({
    super.key,
    required this.parentId,
    this.petId,
    this.existingPet,
  });

  @override
  State<EditPetProfilePage> createState() => _EditPetProfilePageState();
}

class _EditPetProfilePageState extends State<EditPetProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final controller = PetParentProfileController();

  // 🔹 Text controllers
  final TextEditingController _petNameController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();

  // 🔹 Dropdowns
  String? _selectedPetType;
  String? _selectedBreed;
  String? _selectedGender;
  String? _selectedFoodPref;

  // 🔹 Birthday
  DateTime? selectedDate;

  // 🎨 Theme Colors
  static const Color primaryColor = Color(0xFFD5A775);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);

  // 🐾 Pet Dropdown Options
  final List<String> petTypes = ["Dog", "Cat", "Bird", "Fish"];
  final List<String> genders = ["Male", "Female"];
  final List<String> foodPrefs = ["Vegetarian", "Non-Vegetarian", "Mixed"];

  // 🐕 Breeds (same as before)
  final List<String> dogBreeds = [
  "Afghan Hound",
  "Akita",
  "Alaskan Malamute",
  "American Eskimo Dog",
  "American Foxhound",
  "Australian Shepherd",
  "Bakharwal Dog",
  "Basenji",
  "Basset Hound",
  "Beagle",
  "Belgian Malinois",
  "Belgian Tervuren",
  "Bichon Frise",
  "Bloodhound",
  "Border Collie",
  "Borzoi",
  "Boston Terrier",
  "Boxer",
  "Bull Terrier",
  "Bulldog",
  "Bullmastiff",
  "Bully Kutta (Indian Mastiff)",
  "Cane Corso",
  "Cavalier King Charles Spaniel",
  "Chihuahua",
  "Chinese Crested",
  "Chippiparai",
  "Chow Chow",
  "Cocker Spaniel",
  "Collie",
  "Combai",
  "Dachshund",
  "Dalmatian",
  "Doberman Pinscher",
  "English Cocker Spaniel",
  "English Springer Spaniel",
  "French Bulldog",
  "Gaddi Kutta (Himalayan Sheepdog)",
  "German Shepherd",
  "Golden Retriever",
  "Great Dane",
  "Great Pyrenees",
  "Greyhound",
  "Havanese",
  "Himalayan Mastiff",
  "Indian Pariah Dog",
  "Irish Setter",
  "Jack Russell Terrier",
  "Jonangi",
  "Kanni",
  "Keeshond",
  "Labrador Retriever",
  "Lhasa Apso",
  "Maltese",
  "Miniature Pinscher",
  "Miniature Schnauzer",
  "Mudhol Hound (Caravan Hound)",
  "Neapolitan Mastiff",
  "Newfoundland",
  "Norwegian Elkhound",
  "Papillon",
  "Pandikona",
  "Pekingese",
  "Pitt Bull Terrier",
  "Pointer",
  "Pomeranian",
  "Poodle",
  "Pug",
  "Rajapalayam",
  "Rampur Greyhound",
  "Rhodesian Ridgeback",
  "Rottweiler",
  "Saint Bernard",
  "Saluki",
  "Samoyed",
  "Scottish Terrier",
  "Shiba Inu",
  "Shih Tzu",
  "Siberian Husky",
  "Staffordshire Bull Terrier",
  "Tibetan Mastiff",
  "Tibetan Spaniel",
  "Toy Poodle",
  "Vikhan Sheepdog",
  "Weimaraner",
  "Whippet",
  "Yorkshire Terrier",
]; // 🐾 (your long breed list here)
  final List<String> catBreeds = [
  "Abyssinian",
  "Aegean",
  "American Bobtail",
  "American Curl",
  "American Shorthair",
  "American Wirehair",
  "Aphrodite Giant",
  "Arabian Mau",
  "Asian",
  "Asian Semi-longhair",
  "Australian Mist",
  "Balinese",
  "Bambino",
  "Bengal",
  "Birman",
  "Bombay",
  "Brazilian Shorthair",
  "British Longhair",
  "British Shorthair",
  "Burmese",
  "Burmilla",
  "California Spangled",
  "Chantilly-Tiffany",
  "Chartreux",
  "Chausie",
  "Cheetoh",
  "Colorpoint Shorthair",
  "Cornish Rex",
  "Cymric",
  "Cyprus Cat",
  "Devon Rex",
  "Donskoy",
  "Dragon Li",
  "Egyptian Mau",
  "European Burmese",
  "Exotic Shorthair",
  "Foldex Cat",
  "German Rex",
  "Havana Brown",
  "Himalayan",
  "Indian Billi (Indian Domestic Cat)",
  "Japanese Bobtail",
  "Javanese",
  "Khao Manee",
  "Korat",
  "Korean Bobtail",
  "Kurilian Bobtail",
  "LaPerm",
  "Lykoi",
  "Maine Coon",
  "Manx",
  "Mekong Bobtail",
  "Minskin",
  "Munchkin",
  "Nebelung",
  "Norwegian Forest Cat",
  "Ocicat",
  "Ojos Azules",
  "Oriental Longhair",
  "Oriental Shorthair",
  "Persian",
  "Peterbald",
  "Pixie-bob",
  "Ragamuffin",
  "Ragdoll",
  "Russian Blue",
  "Savannah",
  "Scottish Fold",
  "Selkirk Rex",
  "Serengeti",
  "Siamese",
  "Siberian",
  "Singapura",
  "Snowshoe",
  "Sokoke",
  "Somali",
  "Sphynx",
  "Thai Cat",
  "Tonkinese",
  "Toyger",
  "Turkish Angora",
  "Turkish Van",
  "Ukrainian Levkoy",
];
  final List<String> birdBreeds = [
  "African Grey Parrot",
  "Alexandrine Parakeet",
  "Budgerigar (Budgie)",
  "Canary",
  "Cockatiel",
  "Cockatoo",
  "Conure",
  "Eclectus Parrot",
  "Finch",
  "Fischer’s Lovebird",
  "Green-Cheeked Conure",
  "Hahn’s Macaw",
  "Hyacinth Macaw",
  "Indian Ringneck Parakeet",
  "Jardine’s Parrot",
  "Kakariki Parakeet",
  "Lory",
  "Lovebird",
  "Macaw",
  "Monk Parakeet (Quaker Parrot)",
  "Parakeet",
  "Parrotlet",
  "Pionus Parrot",
  "Plum-Headed Parakeet",
  "Rosella",
  "Senegal Parrot",
  "Society Finch",
  "Sun Conure",
  "Yellow-Naped Amazon Parrot",
];
  final List<String> fishBreeds = [
  "Angelfish",
  "Arowana",
  "Betta (Siamese Fighting Fish)",
  "Black Moor Goldfish",
  "Clownfish",
  "Corydoras Catfish",
  "Discus",
  "Dwarf Gourami",
  "Fantail Goldfish",
  "Flowerhorn Cichlid",
  "GloFish",
  "Goldfish",
  "Guppy",
  "Koi",
  "Molly",
  "Neon Tetra",
  "Oscar",
  "Platy",
  "Rainbowfish",
  "Ram Cichlid",
  "Swordtail",
  "Tiger Barb",
  "Tetra",
  "Zebra Danio",
];

  @override
  void initState() {
    super.initState();
    if (widget.existingPet != null) {
      final pet = widget.existingPet!;
      _petNameController.text = pet.name;
      _weightController.text = pet.weight;
      _selectedPetType = pet.type;
      _selectedBreed = pet.breed;
      _selectedGender = pet.gender;
      _selectedFoodPref = pet.foodPreference;
      selectedDate = pet.dateOfBirthday;
    }
  }

  Future<void> _savePet() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      final newPet = PetModel(
        id: widget.petId ?? '',
        name: _petNameController.text,
        type: _selectedPetType ?? '',
        breed: _selectedBreed ?? '',
        gender: _selectedGender ?? '',
        weight: _weightController.text,
        foodPreference: _selectedFoodPref ?? '',
        profileImage: widget.existingPet?.profileImage ?? '',
        dateOfBirthday: selectedDate ?? DateTime.now(),
      );

      if (widget.petId == null) {
        // 🆕 Add new pet
        await controller.addPet(widget.parentId, newPet);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Pet added successfully!")),
        );
      } else {
        // ✏️ Update existing pet
        await controller.updatePet(widget.parentId, newPet);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Pet updated successfully!")),
        );
      }

      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error saving pet: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.petId != null;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Text(
          isEditing ? "Edit Pet Profile" : "Add Pet",
          style: const TextStyle(color: textColor, fontWeight: FontWeight.w600),
        ),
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
              // 🐾 Pet Avatar
              Center(
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: secondaryColor,
                      backgroundImage: widget.existingPet?.profileImage.isNotEmpty == true
                          ? NetworkImage(widget.existingPet!.profileImage)
                          : null,
                      child: widget.existingPet?.profileImage.isEmpty == true
                          ? const Icon(Icons.pets, color: Colors.white, size: 50)
                          : null,
                    ),
                    Positioned(
                      bottom: 0,
                      right: 4,
                      child: CircleAvatar(
                        radius: 15,
                        backgroundColor: primaryColor,
                        child: const Icon(Icons.edit,
                            color: Colors.white, size: 16),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // 🐶 Pet Name
              _buildTextField(_petNameController, "Enter Pet Name"),

              // 🐕 Pet Type
              _buildDropdown(
                hint: "Choose Pet Type",
                value: _selectedPetType,
                items: petTypes,
                onChanged: (val) => setState(() => _selectedPetType = val),
              ),

              // 🐩 Breed
              _buildDropdown(
                hint: "Choose Pet Breed",
                value: _selectedBreed,
                items: _selectedPetType == "Dog"
                    ? dogBreeds
                    : _selectedPetType == "Cat"
                        ? catBreeds
                        : _selectedPetType == "Bird"
                            ? birdBreeds
                            : _selectedPetType == "Fish"
                                ? fishBreeds
                                : [],
                onChanged: (val) => setState(() => _selectedBreed = val),
              ),

              // 🎂 Birthday
              InkWell(
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: selectedDate ?? DateTime(2020),
                    firstDate: DateTime(2000),
                    lastDate: DateTime.now(),
                  );
                  if (picked != null) setState(() => selectedDate = picked);
                },
                child: InputDecorator(
                  decoration: _inputDecoration("Select Birthday"),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        selectedDate == null
                            ? "Select Date"
                            : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
                        style: const TextStyle(color: textColor),
                      ),
                      const Icon(Icons.calendar_today, color: secondaryColor),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // ♂️ Gender
              _buildDropdown(
                hint: "Choose Gender",
                value: _selectedGender,
                items: genders,
                onChanged: (val) => setState(() => _selectedGender = val),
              ),

              // ⚖️ Weight
              _buildTextField(_weightController, "Enter Pet Weight (kg)",
                  type: TextInputType.number),

              // 🍗 Food Pref
              _buildDropdown(
                hint: "Food Preference",
                value: _selectedFoodPref,
                items: foodPrefs,
                onChanged: (val) => setState(() => _selectedFoodPref = val),
              ),

              const SizedBox(height: 25),

              // 💾 Save Button
              ElevatedButton(
                onPressed: _savePet,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  padding:
                      const EdgeInsets.symmetric(vertical: 14, horizontal: 40),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(
                  isEditing ? "Update" : "Save",
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🔧 Helper Widgets
  InputDecoration _inputDecoration(String hint) => InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.grey),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: const Color(0xFFFFF1E0),
      );

  Widget _buildTextField(TextEditingController c, String hint,
          {TextInputType type = TextInputType.text}) =>
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: TextFormField(
          controller: c,
          keyboardType: type,
          decoration: _inputDecoration(hint),
          validator: (val) =>
              val == null || val.isEmpty ? "Please fill this field" : null,
        ),
      );

  Widget _buildDropdown({
    required String hint,
    required String? value,
    required List<String> items,
    required Function(String?) onChanged,
  }) =>
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: DropdownButtonFormField<String>(
          decoration: _inputDecoration(hint),
          value: value,
          items: items
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: onChanged,
        ),
      );
}
