import 'dart:developer';
import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:superx/Controller/petParentDatabase_Controller.dart';
import 'package:superx/Extra/Dialogue.dart';
import 'package:superx/Model/PetParentDatabase_Model.dart';
import 'package:superx/Model/petDatabase_model.dart';
import 'package:superx/View/LoginScreen_View.dart';
import 'package:superx/View/SignUpScreen_Part1_View.dart';

class PetParentsignupView extends StatefulWidget {
  const PetParentsignupView({super.key});

  @override
  State<PetParentsignupView> createState() => _PetParentsignupViewState();
}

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

class _PetParentsignupViewState extends State<PetParentsignupView>
    with TickerProviderStateMixin {

  File? profileImage;
  File? petImage;
     String? email=SignUpPart1ViewState.sharedEmail;
  String? password=SignUpPart1ViewState.sharedPassword;
  String name=SignUpPart1ViewState.sharedName!;
  String address=SignUpPart1ViewState.sharedAddress!;
  String city=SignUpPart1ViewState.shardeCity!;
  String state=SignUpPart1ViewState.sharedState!;
  String userType=SignUpPart1ViewState.sharedUserType!;
   String? petParentprofileUrl;
   String? petprofileUrl;
   String? parentId;
  final ImagePicker _picker = ImagePicker();

  // name: pet.petNameController,
      // gender: ,
      // type: ,
      // weight: ,      
      // breed: ,
      // foodPreference: ,

  FirebaseStorage firebaseStorage = FirebaseStorage.instance;
  String? profileImagePath;
  String? profileImageName;
  
  String? petImagePath;
  String? petImageName;

  List<PetInfo> pets = [];

  final List<String> fishBreeds = [
    "Angelfish", "Arowana", "Betta (Siamese Fighting Fish)", "Black Moor Goldfish",
    "Clownfish", "Corydoras Catfish", "Discus", "Dwarf Gourami", "Fantail Goldfish",
    "Flowerhorn Cichlid", "GloFish", "Goldfish", "Guppy", "Koi", "Molly", "Neon Tetra",
    "Oscar", "Platy", "Rainbowfish", "Ram Cichlid", "Swordtail", "Tiger Barb", "Tetra", "Zebra Danio",
  ];

  final List<String> birdBreeds = [
    "African Grey Parrot", "Alexandrine Parakeet", "Budgerigar (Budgie)", "Canary",
    "Cockatiel", "Cockatoo", "Conure", "Eclectus Parrot", "Finch", "Fischer’s Lovebird",
    "Green-Cheeked Conure", "Hahn’s Macaw", "Hyacinth Macaw", "Indian Ringneck Parakeet",
    "Jardine’s Parrot", "Kakariki Parakeet", "Lory", "Lovebird", "Macaw", "Monk Parakeet (Quaker Parrot)",
    "Parakeet", "Parrotlet", "Pionus Parrot", "Plum-Headed Parakeet", "Rosella", "Senegal Parrot",
    "Society Finch", "Sun Conure", "Yellow-Naped Amazon Parrot",
  ];

  final List<String> dogBreeds = [
    "Afghan Hound", "Akita", "Alaskan Malamute", "American Eskimo Dog", "American Foxhound",
    "Australian Shepherd", "Bakharwal Dog", "Basenji", "Basset Hound", "Beagle", "Belgian Malinois",
    "Belgian Tervuren", "Bichon Frise", "Bloodhound", "Border Collie", "Boston Terrier", "Boxer",
    "Bull Terrier", "Bulldog", "Bullmastiff", "Bully Kutta (Indian Mastiff)", "Cane Corso",
    "Cocker Spaniel", "Dalmatian", "Doberman Pinscher", "French Bulldog", "German Shepherd",
    "Golden Retriever", "Great Dane", "Labrador Retriever", "Pug", "Rottweiler", "Siberian Husky",
    "Shih Tzu", "Tibetan Mastiff"
  ];

  final List<String> catBreeds = [
    "Abyssinian", "Bengal", "Bombay", "British Shorthair", "Himalayan",
    "Indian Billi (Indian Domestic Cat)", "Maine Coon", "Persian", "Ragdoll", "Sphynx"
  ];

  final List<String> petTypes = ["Dog", "Cat", "Bird", "Fish"];
  final List<String> genders = ["Male", "Female"];
  final List<String> foodPrefs = ["Vegetarian", "Non-Vegetarian", "Mixed"];

  double progressValue = 0.0;
  bool allFieldsFilled = false;
  bool isSubmitting = false;

  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);
  static const Color buttonColor = Color.fromARGB(255, 174, 136, 95);



  @override
  void initState() {
    super.initState();
  }

  void updateProgress() {
    List<bool> parentFields = [profileImage != null];
    int total = parentFields.length;
    int filled = parentFields.where((f) => f).length;

    for (var pet in pets) {
      total += 8;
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
      allFieldsFilled = pets.isNotEmpty && filled == total;
    });
  }

  Future<void> pickProfileImage() async {
    try {
      final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 75);
      if (pickedFile != null) {
        profileImage = File(pickedFile.path);
        profileImagePath=pickedFile.path;
        log("$profileImagePath");
        profileImageName=pickedFile.name + DateTime.now().toString();
        log("$profileImageName");
        setState(() => profileImage = File(pickedFile.path));
        updateProgress();
      }
    } catch (e) { 
      debugPrint("profile image pick error: $e");
    }
  }

  Future<void> pickPetImage(PetInfo pet) async {
    try {
      final XFile? pickedpetImage = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 75);
      if (pickedpetImage != null) {
        petImage = File(pickedpetImage.path);
        petImagePath=pickedpetImage.path;
        log("$profileImagePath");
        petImageName=pickedpetImage.name + DateTime.now().toString();
        log("$petImageName");
        setState(() => pet.petImage = File(pickedpetImage.path));
        updateProgress();
      }
    } catch (e) {
      debugPrint("pet image pick error: $e");
    }
  }

  Future<void> handleSubmit() async {
    setState(() => isSubmitting = true);
    await Future.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => PetSorgeLoginPage()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Hello, Pet Parent",
            style: TextStyle(color: textColor, fontWeight: FontWeight.bold)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => PetSorgeLoginPage()),
              (route) => false,
            ),
            child: const Text("Skip", style: TextStyle(color: primaryColor, fontSize: 16)),
          ),
        ],
      ),
      body: AnimatedContainer(
        duration: 600.ms,
        curve: Curves.easeInOut,
        padding: const EdgeInsets.all(22),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Subtle animated progress bar
              LinearProgressIndicator(
                value: progressValue,
                backgroundColor: Colors.grey[300],
                color: primaryColor,
                minHeight: 6,
              )
                  .animate()
                  .fadeIn(duration: 500.ms)
                  .shimmer(duration: 1.seconds)
                  .scale(begin: const Offset(0.95, 1)),

              const SizedBox(height: 20),

              // Animated profile photo picker
              Center(
                child: GestureDetector(
                  onTap: pickProfileImage,
                  child: AnimatedContainer(
                    duration: 300.ms,
                    curve: Curves.easeOut,
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 48,
                          backgroundColor: secondaryColor.withOpacity(0.4),
                          backgroundImage:
                              profileImage != null ? FileImage(profileImage!) : null,
                          child: profileImage == null
                              ? const Icon(Icons.camera_alt, color: Colors.white, size: 35)
                                  .animate()
                                  .fadeIn(duration: 500.ms)
                              : null,
                        ),
                        const SizedBox(height: 8),
                        const Text("Upload Profile Photo",
                                style: TextStyle(
                                    color: textColor, fontWeight: FontWeight.w500))
                            .animate()
                            .fadeIn(duration: 600.ms)
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Add pet button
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
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
              ).animate().slideY(begin: 0.2, duration: 400.ms).fadeIn(),

              const SizedBox(height: 20),

              // Pet cards with subtle entrance animation
              Column(
                children: List.generate(pets.length, (index) {
                  final pet = pets[index];
                  return AnimatedContainer(
                    duration: 400.ms,
                    curve: Curves.easeInOut,
                    margin: const EdgeInsets.only(bottom: 18),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF1E0),
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.brown.withOpacity(0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        )
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () => pickPetImage(pet),
                                child: AnimatedScale(
                                  duration: 250.ms,
                                  scale: 1,
                                  child: CircleAvatar(
                                    radius: 26,
                                    backgroundColor: primaryColor.withOpacity(0.35),
                                    backgroundImage: pet.petImage != null
                                        ? FileImage(pet.petImage!)
                                        : null,
                                    child: pet.petImage == null
                                        ? const Icon(Icons.pets, color: Colors.white)
                                        : null,
                                  ),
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
                                  setState(() => pets.removeAt(index));
                                  updateProgress();
                                },
                                icon: const Icon(Icons.delete, color: Colors.redAccent),
                              ),
                            ],
                          ).animate().fadeIn(duration: 500.ms),

                          const SizedBox(height: 12),

                          // Every input field has a slight fade+slide animation
                          _animatedField(
                            TextFormField(
                              controller: pet.petNameController,
                              decoration: _inputDecoration("Enter Pet Name"),
                              onChanged: (_) => updateProgress(),
                            ),
                          ),

                          const SizedBox(height: 12),
                          _animatedField(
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
                              decoration: _inputDecoration("Choose Pet Type"),
                            ),
                          ),

                          const SizedBox(height: 12),
                          _animatedField(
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
                                  .map((b) =>
                                      DropdownMenuItem<String>(value: b, child: Text(b)))
                                  .toList(),
                              onChanged: (val) {
                                setState(() => pet.selectedBreed = val);
                                updateProgress();
                              },
                              decoration: _inputDecoration("Choose Pet Breed"),
                            ),
                          ),

                          const SizedBox(height: 12),
                          _animatedField(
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
                                decoration: _inputDecoration("Select Pet DOB"),
                                child: Text(
                                  pet.selectedDOB == null
                                      ? "Choose Date"
                                      : "${pet.selectedDOB!.day}/${pet.selectedDOB!.month}/${pet.selectedDOB!.year}",
                                  style: const TextStyle(color: textColor),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                flex: 2,
                                child: _animatedField(
                                  DropdownButtonFormField<String>(
                                    value: pet.selectedGender,
                                    items: genders
                                        .map((g) => DropdownMenuItem(
                                            value: g, child: Text(g)))
                                        .toList(),
                                    onChanged: (val) {
                                      setState(() => pet.selectedGender = val);
                                      updateProgress();
                                    },
                                    decoration: _inputDecoration("Gender"),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                flex: 3,
                                child: _animatedField(
                                  TextFormField(
                                    controller: pet.weightController,
                                    keyboardType: TextInputType.number,
                                    decoration: _inputDecoration("Weight (kg)"),
                                    onChanged: (_) => updateProgress(),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 12),
                          _animatedField(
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
                              decoration: _inputDecoration("Food Preference"),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                      .animate()
                      .fadeIn(duration: 600.ms, delay: (index * 100).ms)
                      .slideY(begin: 0.2, curve: Curves.easeOut);
                }),
              ),

              const SizedBox(height: 25),

              // Submit section
              LinearProgressIndicator(
                value: progressValue,
                color: primaryColor,
                backgroundColor: Colors.grey.shade300,
                minHeight: 8,
              ).animate().fadeIn().shimmer(),

              const SizedBox(height: 20),

              AnimatedSwitcher(
                duration: 450.ms,
                child: isSubmitting
                    ? Container(
                        key: const ValueKey('loading'),
                        height: 55,
                        width: 55,
                        decoration: BoxDecoration(
                          color: buttonColor,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: const Icon(Icons.check, color: Colors.white)
                            .animate()
                            .scale(duration: 400.ms),
                      )
                    : SizedBox(
                        key: const ValueKey('submit'),
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: () async {
                            if (isSubmitting) return;
                    setState(() => isSubmitting = true);
                    showDialog(
                      context: context,
                       barrierDismissible: false,
                        builder: (_) => const Center(child: CircularProgressIndicator()),
                      );
                     try {    
                     await SignUpPart1ViewState.signup(
                      email: email!, password: password!);

                      // storage
                    await uploadProfileImage();
                     await uploadPetImage();
    
                     petParentprofileUrl = await getProfileImageurl();
                    petprofileUrl = await getPetImageurl();

                    // collection
                    // addParent();
                    // addPet();

                    await addParentAndPets();

                     showSimpleDialog(
                     context,
                     title: "Signup Successful ",
                     message: "Welcome Pet Parent!",
                        );

                     await Future.delayed(const Duration(seconds: 1));

                     Navigator.pushAndRemoveUntil(
                     context,
                     MaterialPageRoute(builder: (_) => PetSorgeLoginPage()),
                     (route) => false,
                      );

                   } on FirebaseAuthException catch (e) {
                   Navigator.pop(context);

                   showSimpleDialog(context,
                   title: "Signup Failed ❌",
                   message: e.message ?? "Something went wrong");
                   }
                     setState(() => isSubmitting = false);
                   },
                          
                          style: ElevatedButton.styleFrom(
                            backgroundColor: buttonColor,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                          child: const Text("Sign Up",
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 16))
                              .animate()
                              .fadeIn(duration: 500.ms)
                              .slideY(begin: 0.3),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }

  Widget _animatedField(Widget child) {
    return child
        .animate()
        .fadeIn(duration: 400.ms)
        .slideY(begin: 0.15, duration: 400.ms, curve: Curves.easeOut);
  }

  Future<void>uploadProfileImage()async{
    await firebaseStorage.ref().child(profileImageName!).putFile(File(profileImagePath!));

  }

  Future<String>getProfileImageurl()async{
    String profileUrl =await firebaseStorage.ref().child(profileImageName!).getDownloadURL();
    return profileUrl;
  }

  Future<void>uploadPetImage()async{
    await firebaseStorage.ref().child(petImageName!).putFile(File(petImagePath!));
  }

  Future<String>getPetImageurl()async{
    String petImageurl =await  firebaseStorage.ref().child(petImageName!).getDownloadURL();
    return petImageurl;
  }
  void addParent()async{

    Parent parent=Parent(
      name: name,
      email: email!,
      address: address,
      state: state,
      city: city,
      userType: userType,
      parentProfileImage: petParentprofileUrl!
    );
    PetparentdatabaseController petparentdatabaseController=PetparentdatabaseController();
    parentId= await petparentdatabaseController.addParent(parent);
  }
    void addPet()async{

    Pet pet=Pet(
      name: PetInfo().petNameController.text,
      gender: PetInfo().selectedGender!,
      type: PetInfo().selectedPetType!,
      weight: PetInfo().weightController.text,      
      breed: PetInfo().selectedBreed!,
      foodPreference: PetInfo().selectedFoodPref!,
      profileImage: petprofileUrl!,
      dateOfBirthday: PetInfo().selectedDOB!,

    );
    
    PetparentdatabaseController petparentdatabaseController=PetparentdatabaseController();
    parentId= await petparentdatabaseController.addPet(parentId!, pet);
  }


  Future<void> addParentAndPets() async {
  PetparentdatabaseController controller = PetparentdatabaseController();

  // 1️⃣ Add parent first and wait for the ID
  Parent parent = Parent(
    name: name,
    email: email!,
    address: address,
    state: state,
    city: city,
    userType: userType,
    parentProfileImage: petParentprofileUrl!,
  );

  String newParentId = await controller.addParent(parent);

  // 2️⃣ Add each pet under that parent
  for (var petInfo in pets) {
    Pet pet = Pet(
      name: petInfo.petNameController.text,
      gender: petInfo.selectedGender!,
      type: petInfo.selectedPetType!,
      weight: petInfo.weightController.text,
      breed: petInfo.selectedBreed!,
      foodPreference: petInfo.selectedFoodPref!,
      profileImage: petprofileUrl!,
      dateOfBirthday: petInfo.selectedDOB!,
    );

    await controller.addPet(newParentId, pet);
  }

  parentId = newParentId; // save for later if needed
}

}