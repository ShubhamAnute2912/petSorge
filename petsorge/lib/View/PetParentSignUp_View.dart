import 'dart:developer';
import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:superx/Extra/Dialogue.dart';
import 'package:superx/View/LoginScreen_View.dart';
import 'package:superx/View/SignUpScreen_Part1_View.dart'; // keep your existing login view import

class PetParentsignupView extends StatefulWidget {
  const PetParentsignupView({super.key});

  @override
  State<PetParentsignupView> createState() => _PetParentsignupViewState();
}

// -------------------- Pet model --------------------
class PetInfo {
  final TextEditingController petNameController = TextEditingController();
  final TextEditingController weightController = TextEditingController();
  DateTime? selectedDOB;
  String? selectedPetType;
  String? selectedBreed;
  String? selectedGender;
  String? selectedFoodPref;
  File? petImage;
}

// -------------------- Main Widget --------------------
class _PetParentsignupViewState extends State<PetParentsignupView>
    with TickerProviderStateMixin {
  // Parent
  //final TextEditingController nameController = TextEditingController();
  File? profileImage;
  final ImagePicker _picker = ImagePicker();

  // Pets list
  List<PetInfo> pets = [];

  // Breed lists (as you provided)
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
  ];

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

  final List<String> petTypes = ["Dog", "Cat", "Bird", "Fish"];
  final List<String> genders = ["Male", "Female"];
  final List<String> foodPrefs = ["Vegetarian", "Non-Vegetarian", "Mixed"];

  // UI
  double progressValue = 0.0;
  bool allFieldsFilled = false;
  bool isSubmitting = false;

  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);
  static const Color buttonColor = Color.fromARGB(255, 174, 136, 95);


String? email=SignUpPart1ViewState.sharedEmail;
  String? password=SignUpPart1ViewState.sharedPassword;
  
  @override
  void initState() {
    super.initState();
    // nameController.addListener(updateProgress);
  }

  // -------------------- Progress logic --------------------
  void updateProgress() {
    // Parent
    List<bool> parentFields = [
      // nameController.text.isNotEmpty,
      profileImage != null,
    ];

    int total = parentFields.length;
    int filled = parentFields.where((f) => f).length;

    for (var pet in pets) {
      total += 8; // petImage + petName + type + breed + dob + gender + weight + food
      filled += [
        pet.petImage != null,
        pet.petNameController.text.isNotEmpty,
        pet.selectedPetType != null,
        pet.selectedBreed != null,
        pet.selectedDOB != null,
        pet.selectedGender != null,
        pet.weightController.text.isNotEmpty,
        pet.selectedFoodPref != null,
      ].where((f) => f).length;
    }

    setState(() {
      progressValue = total == 0 ? 0.0 : (filled / total);
      // require at least one pet to be considered complete
      allFieldsFilled = pets.isNotEmpty && filled == total;
    });
  }

  // -------------------- Image pickers --------------------
  Future<void> pickProfileImage() async {
    try {
      final XFile? picked =
          await _picker.pickImage(source: ImageSource.gallery, imageQuality: 75);
      if (picked != null) {
        setState(() => profileImage = File(picked.path));
        updateProgress();
      }
    } catch (e) {
      debugPrint("profile image pick error: $e");
    }
  }

  Future<void> pickPetImage(PetInfo pet) async {
    try {
      final XFile? picked =
          await _picker.pickImage(source: ImageSource.gallery, imageQuality: 75);
      if (picked != null) {
        setState(() => pet.petImage = File(picked.path));
        updateProgress();
      }
    } catch (e) {
      debugPrint("pet image pick error: $e");
    }
  }

  // -------------------- Submit --------------------
  Future<void> handleSubmit() async {
    setState(() => isSubmitting = true);
    // small delay so animation shows
    await Future.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    // TODO: replace with actual sign up logic / API calls
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => PetSorgeLoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "Hello, Pet Parent",
          style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => PetSorgeLoginPage()),
              (route) => false,
            ),
            child: const Text(
              "Skip",
              style: TextStyle(color: primaryColor, fontSize: 16),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Progress bar
            LinearProgressIndicator(
              value: progressValue,
              backgroundColor: Colors.grey[300],
              color: primaryColor,
              minHeight: 6,
              // borderRadius not directly available on LinearProgressIndicator in older Flutter
            ).animate().fadeIn(duration: 400.ms),

            const SizedBox(height: 16),

            // Parent profile image
            Center(
              child: GestureDetector(
                onTap: pickProfileImage,
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 45,
                      backgroundColor: secondaryColor.withOpacity(0.5),
                      backgroundImage:
                          profileImage != null ? FileImage(profileImage!) : null,
                      child: profileImage == null
                          ? const Icon(Icons.camera_alt,
                              color: Colors.white, size: 35)
                          : null,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Upload Profile Photo",
                      style:
                          TextStyle(color: textColor, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 22),

            // Parent name
            // TextFormField(
            //   controller: nameController,
            //   decoration: InputDecoration(
            //     labelText: "Enter Full Name",
            //     filled: true,
            //     fillColor: const Color(0xFFFFF1E0),
            //     border: OutlineInputBorder(
            //       borderRadius: BorderRadius.circular(15),
            //       borderSide: BorderSide.none,
            //     ),
            //   ),
            // ),

            // const SizedBox(height: 18),

            // Add another pet button (adds new pet card)
            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  pets.add(PetInfo());
                });
                updateProgress();
              },
              icon: const Icon(Icons.add),
              label: const Text("Add Pet"),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15)),
              ),
            ),

            const SizedBox(height: 18),

            // Dynamic pet cards
            Column(
              children: List.generate(pets.length, (index) {
                final pet = pets[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 18),
                  color: const Color(0xFFFFF1E0),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15)),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // header row with small avatar + title + delete
                        Row(
                          children: [
                            // small pet avatar
                            GestureDetector(
                              onTap: () => pickPetImage(pet),
                              child: CircleAvatar(
                                radius: 26,
                                backgroundColor: primaryColor.withOpacity(0.35),
                                backgroundImage:
                                    pet.petImage != null ? FileImage(pet.petImage!) : null,
                                child: pet.petImage == null
                                    ? const Icon(Icons.pets, color: Colors.white)
                                    : null,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                "Pet ${index + 1}",
                                style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: textColor),
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  pets.removeAt(index);
                                });
                                updateProgress();
                              },
                              icon: const Icon(Icons.delete, color: Colors.red),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        // Pet name
                        TextFormField(
                          controller: pet.petNameController,
                          decoration: InputDecoration(
                            labelText: "Enter Pet Name",
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none),
                          ),
                          onChanged: (_) => updateProgress(),
                        ),

                        const SizedBox(height: 12),

                        // Pet type dropdown
                        DropdownButtonFormField<String>(
                          value: pet.selectedPetType,
                          items: petTypes
                              .map((t) =>
                                  DropdownMenuItem(value: t, child: Text(t)))
                              .toList(),
                          onChanged: (val) {
                            setState(() {
                              pet.selectedPetType = val;
                              pet.selectedBreed = null;
                            });
                            updateProgress();
                          },
                          decoration: InputDecoration(
                            labelText: "Choose Pet Type",
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none),
                          ),
                        ),

                        const SizedBox(height: 12),

                        // Breed (dynamic list)
                        DropdownButtonFormField<String>(
                          value: pet.selectedBreed,
                          items: (pet.selectedPetType == "Dog"
                                  ? dogBreeds
                                  : pet.selectedPetType == "Cat"
                                      ? catBreeds
                                      : pet.selectedPetType == "Bird"
                                          ? birdBreeds
                                          : pet.selectedPetType == "Fish"
                                              ? fishBreeds
                                              : [])
                              .map((b) => DropdownMenuItem<String>(value: b, child: Text(b)))
                              .toList(),
                          onChanged: (val) {
                            setState(() => pet.selectedBreed = val);
                            updateProgress();
                          },
                          decoration: InputDecoration(
                            labelText: "Choose Pet Breed",
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none),
                          ),
                        ),

                        const SizedBox(height: 12),

                        // DOB picker
                        InkWell(
                          onTap: () async {
                            final picked = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(2000),
                              lastDate: DateTime.now(),
                            );
                            if (picked != null) {
                              setState(() => pet.selectedDOB = picked);
                              updateProgress();
                            }
                          },
                          child: InputDecorator(
                            decoration: InputDecoration(
                              labelText: "Select Pet DOB",
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide.none),
                            ),
                            child: Text(
                              pet.selectedDOB == null
                                  ? "Choose Date"
                                  : "${pet.selectedDOB!.day}/${pet.selectedDOB!.month}/${pet.selectedDOB!.year}",
                              style: const TextStyle(color: textColor),
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        // Gender & Weight in a row
                        Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: DropdownButtonFormField<String>(
                                value: pet.selectedGender,
                                items: genders
                                    .map((g) =>
                                        DropdownMenuItem(value: g, child: Text(g)))
                                    .toList(),
                                onChanged: (val) {
                                  setState(() => pet.selectedGender = val);
                                  updateProgress();
                                },
                                decoration: InputDecoration(
                                  labelText: "Gender",
                                  filled: true,
                                  fillColor: Colors.white,
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide.none),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              flex: 3,
                              child: TextFormField(
                                controller: pet.weightController,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  labelText: "Weight (kg)",
                                  filled: true,
                                  fillColor: Colors.white,
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide.none),
                                ),
                                onChanged: (_) => updateProgress(),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        // Food preference
                        DropdownButtonFormField<String>(
                          value: pet.selectedFoodPref,
                          items: foodPrefs
                              .map((f) =>
                                  DropdownMenuItem(value: f, child: Text(f)))
                              .toList(),
                          onChanged: (val) {
                            setState(() => pet.selectedFoodPref = val);
                            updateProgress();
                          },
                          decoration: InputDecoration(
                            labelText: "Food Preference",
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),

            const SizedBox(height: 22),

            // Submit area: progress visual + animated button
            LinearProgressIndicator(
              value: progressValue,
              color: primaryColor,
              backgroundColor: Colors.grey.shade300,
              minHeight: 8,
            ),

            const SizedBox(height: 18),

            AnimatedSwitcher(
              duration: const Duration(milliseconds: 450),
              child: isSubmitting
                  ? Container(
                      key: const ValueKey('loading'),
                      height: 55,
                      width: 55,
                      decoration: BoxDecoration(
                        color: buttonColor,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Icon(Icons.check, color: Colors.white),
                    )
                  : SizedBox(
                      key: const ValueKey('submit'),
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: ()async{
                          try {
                         await SignUpPart1ViewState.signup(email: email!,password: password!);
                        log(email!);
                        showSimpleDialog(context,title:"signup completed",message:"User Signup Successfully",Color: Colors.green);
                       } on FirebaseAuthException catch(e) {
                        if(e.code=="weak-password"){
                        showSimpleDialog(context,title:"Error",message:"Password should be at least 6 characters"  );
                        }else{
                          showSimpleDialog(context,title:"Error",message:"Enter valid data"  );
                        }
                       }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: buttonColor,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text("Sign Up",
                            style:
                                TextStyle(color: Colors.white, fontSize: 16)),
                      ),
                    ),
            ).animate().fadeIn(duration: 400.ms),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    // nameController.dispose();
    for (var p in pets) {
      p.petNameController.dispose();
      p.weightController.dispose();
    }
    super.dispose();
  }
}


