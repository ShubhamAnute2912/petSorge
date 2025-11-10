import 'dart:developer';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:superx/Controller/AccommodatorDatabase_controller.dart';
import 'package:superx/Extra/Dialogue.dart';
import 'package:superx/Model/AccommodatorDatabase_model.dart';
import 'package:superx/View/LoginScreen_View.dart';
import 'package:superx/View/SignUpScreen_Part1_View.dart';

class AccommodatorsignupView extends StatefulWidget {
  const AccommodatorsignupView({super.key});

  @override
  State<AccommodatorsignupView> createState() => _AccommodatorsignupViewState();
}

class _AccommodatorsignupViewState extends State<AccommodatorsignupView>
    with TickerProviderStateMixin {
  
  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);
  static const Color buttonColor = Color.fromARGB(255, 174, 136, 95);

  // Controllers
  TextEditingController experienceController = TextEditingController();
  TextEditingController availableServicesController = TextEditingController();
  TextEditingController maxPetsController = TextEditingController();

  String? email=SignUpPart1ViewState.sharedEmail;
  String? password=SignUpPart1ViewState.sharedPassword;
  String name=SignUpPart1ViewState.sharedName!;
  String address=SignUpPart1ViewState.sharedAddress!;
  String city=SignUpPart1ViewState.shardeCity!;
  String state=SignUpPart1ViewState.sharedState!;
  String userType=SignUpPart1ViewState.sharedUserType!;

  String? profileUrl;
  String? facilityPhotoUrl;
  
  // Booleans
  bool provideFood = false;
  bool spaceAvailable = false;
  bool acAvailable = false;
  bool homeVisitAvailable = false;
  bool cctvAvailable = false;

  // Files
  File? facilityPhoto;
  File? profileImage;

  String? profileImagePath;
  String? profileImageName;

  String? facilityImageName;
  String? facilityImagePath;

  FirebaseStorage firebaseStorage = FirebaseStorage.instance;

  // Slots
  List<String> selectedSlots = [];
  List<String> allSlots = [
    "8 AM - 10 AM",
    "10 AM - 12 PM",
    "12 PM - 2 PM",
    "2 PM - 4 PM",
    "4 PM - 6 PM",
    "6 PM - 8 PM",
  ];

  // Animation + progress state
  double progressValue = 0.0;
  bool allFieldsFilled = false;
  bool isSubmitting = false;
  bool fileUploaded = false;

  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    experienceController.addListener(updateProgress);
    availableServicesController.addListener(updateProgress);
    maxPetsController.addListener(updateProgress);
  }

  void updateProgress() {
    int filled = 0;
    if (experienceController.text.isNotEmpty) filled++;
    if (availableServicesController.text.isNotEmpty) filled++;
    if (maxPetsController.text.isNotEmpty) filled++;
    if (facilityPhoto != null) filled++;
    if (selectedSlots.isNotEmpty) filled++;

    double newProgress = filled / 5.0;
    setState(() {
      progressValue = newProgress;
      allFieldsFilled = newProgress == 1.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "Hello, Accommodator",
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
            // 🔹 Progress bar
            LinearProgressIndicator(
              value: progressValue,
              backgroundColor: Colors.grey[300],
              color: primaryColor,
              minHeight: 6,
              borderRadius: BorderRadius.circular(10),
            ).animate().fadeIn(duration: 400.ms),

            const SizedBox(height: 25),

            Center(
              child: GestureDetector(
                onTap: () async {
                  await pickProfileImage();
                  updateProgress();
                },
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
                      style: TextStyle(
                          color: textColor, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
            ),
                  const SizedBox(height: 18),

            // 🔹 Experience
            Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: TextFormField(
                
                controller: experienceController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Enter Experience (in years)",
                  filled: true,
                  fillColor: const Color(0xFFFFF1E0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            // 🔹 Available Services
            Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: TextFormField(
                controller: availableServicesController,
                decoration: InputDecoration(
                  labelText: "Enter Available Services",
                  filled: true,
                  fillColor: const Color(0xFFFFF1E0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            // 🔹 Max Pets
            Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: TextFormField(
                controller: maxPetsController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Number of pets you can Accommodate (at a time)",
                  filled: true,
                  fillColor: const Color(0xFFFFF1E0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            // 🔹 Available Time Slots
            const Text(
              "Select Available Time Slots",
              style: TextStyle(
                  fontWeight: FontWeight.w600, color: textColor, fontSize: 16),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: allSlots.map((slot) {
                bool selected = selectedSlots.contains(slot);
                return ChoiceChip(
                  label: Text(slot),
                  selected: selected,
                  selectedColor: primaryColor.withOpacity(0.7),
                  onSelected: (value) {
                    setState(() {
                      if (value) {
                        selectedSlots.add(slot);
                      } else {
                        selectedSlots.remove(slot);
                      }
                      updateProgress();
                    });
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 18),

            // 🔹 Feature switches
            SwitchListTile(
              title: const Text("Provide Food",
                  style: TextStyle(
                      color: textColor, fontWeight: FontWeight.w500)),
              value: provideFood,
              onChanged: (val) {
                setState(() => provideFood = val);
              },
              activeColor: primaryColor,
            ),
            SwitchListTile(
              title: const Text("Space Available",
                  style: TextStyle(
                      color: textColor, fontWeight: FontWeight.w500)),
              value: spaceAvailable,
              onChanged: (val) {
                setState(() => spaceAvailable = val);
              },
              activeColor: primaryColor,
            ),
            SwitchListTile(
              title: const Text("AC Available",
                  style: TextStyle(
                      color: textColor, fontWeight: FontWeight.w500)),
              value: acAvailable,
              onChanged: (val) {
                setState(() => acAvailable = val);
              },
              activeColor: primaryColor,
            ),
            SwitchListTile(
              title: const Text("Home visit availaible",
                  style: TextStyle(
                      color: textColor, fontWeight: FontWeight.w500)),
              value: homeVisitAvailable,
              onChanged: (val) {
                setState(() => homeVisitAvailable = val);
              },
              activeColor: primaryColor,
            ),
            SwitchListTile(
              title: const Text("CCTV Available",
                  style: TextStyle(
                      color: textColor, fontWeight: FontWeight.w500)),
              value: cctvAvailable,
              onChanged: (val) {
                setState(() => cctvAvailable = val);
              },
              activeColor: primaryColor,
            ),

            const SizedBox(height: 18),

            // 🔹 Upload Facility Photo
            ElevatedButton.icon(
              onPressed: () async {
                await pickfacilityImage();
                if (facilityPhoto != null) {
                  setState(() => fileUploaded = true);
                  updateProgress();
                  Future.delayed(const Duration(seconds: 1), () {
                    setState(() => fileUploaded = false);
                  });
                }
              },
              icon: fileUploaded
                  ? const Icon(Icons.check_circle, color: Colors.white)
                      .animate()
                      .scale()
                      .then(delay: 300.ms)
                      .fadeOut()
                  : const Icon(Icons.upload_file),
              label: Text(
                  fileUploaded ? "Uploaded!" : "Upload Facility Photo"),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15)),
              ),
            ),

            const SizedBox(height: 20),

            // 🔹 Submit Button
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 600),
              transitionBuilder: (child, animation) =>
                  ScaleTransition(scale: animation, child: child),
              child: isSubmitting
                  ? Container(
                      key: const ValueKey("loading"),
                      height: 55,
                      width: 55,
                      decoration: const BoxDecoration(
                        color: buttonColor,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.check, color: Colors.white)
                          .animate()
                          .scale(duration: 600.ms),
                    )
                  : ElevatedButton(
                      key: const ValueKey("submit"),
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
                    await uploadFacilityImage();
    
                    profileUrl = await getProfileImageurl();
                    facilityPhotoUrl = await getFacilityImageurl();
                    // collection
                    addAccommodator();
                     Navigator.pop(context);

                     showSimpleDialog(
                     context,
                     title: "Signup Successful ",
                     message: "Welcome Accommodator!",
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
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 55),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15)),
                      ),
                      child: const Text("Sign Up"),
                    ),
            ),
          ],
        ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2, end: 0),
      ),
    );
  }

  Future<void> pickDocument() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        allowedExtensions: ['jpg', 'jpeg', 'png'],
      );
      if (result != null && result.files.single.path != null) {
        facilityPhoto = File(result.files.single.path!);
        setState(() {});
      }
    } catch (e) {
      debugPrint("Error picking facility photo: $e");
    }
  }

  PetSorgeLoginPage pt =PetSorgeLoginPage();

  void handleSubmit() async {
    // setState(() => isSubmitting = true);
    // await Future.delayed(1.seconds);
    // pt.userDefinedPetSorgeLoginPage("Accommodator");

    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => PetSorgeLoginPage()),
      );
    }
  }

  Future<void> pickProfileImage() async {
    try {
      final XFile? pickedFile =
          await _picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        profileImage = File(pickedFile.path);

        profileImagePath=pickedFile.path;
        log("$profileImagePath");
        profileImageName=pickedFile.name + DateTime.now().toString();
        log("$profileImageName");
                
        setState(() {});
      }
    } catch (e) {
      debugPrint("Error picking image: $e");
    }
  }

  Future<void> pickfacilityImage() async {
    try {
      final XFile? pickedFile =
          await _picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        facilityPhoto = File(pickedFile.path);

        facilityImagePath=pickedFile.path;
        log("$facilityImagePath");
        facilityImageName=pickedFile.name + DateTime.now().toString();
        log("$facilityImageName");

        setState(() {});
      }
    } catch (e) {
      debugPrint("Error picking image: $e");
    }
  }

  Future<void>uploadProfileImage()async{
    await firebaseStorage.ref().child(profileImageName!).putFile(File(profileImagePath!));

  }

  Future<String>getProfileImageurl()async{
    String profileUrl =await firebaseStorage.ref().child(profileImageName!).getDownloadURL();
    return profileUrl;
  }

  Future<void>uploadFacilityImage()async{
    await firebaseStorage.ref().child(facilityImageName!).putFile(File(facilityImagePath!));

  }

  Future<String>getFacilityImageurl()async{
    String facilityImageUrl =await firebaseStorage.ref().child(facilityImageName!).getDownloadURL();
    return facilityImageUrl;
  }

  final bool verifired = true;

  void addAccommodator()async{
    profileUrl = await getProfileImageurl();
    facilityPhotoUrl = await getFacilityImageurl();
    Accommodator acc = Accommodator(
      accName: name,
      email: email!, 
      city: city,
      password: password!, 
      // isVerified: : verifired!,
      address: address,
      experience: experienceController.text.trim(), 
      availableServices: availableServicesController.text.trim(), 
      maxPetsAllowed: maxPetsController.text.trim(), 
      availableTimeSlots: selectedSlots, 
      provideFood: provideFood, 
      spaceAvailable: spaceAvailable, 
      acAvailable: acAvailable, 
      homeVisitAvailable: homeVisitAvailable, 
      cctvAvailable: cctvAvailable,
      facilityImageUrl: facilityPhotoUrl!,
      profileImageUrl: profileUrl,
      userType: "Accommodator",
       isVerified: true
    );

      obj.addAccommodator(acc);
  }
  
  AccommodatordatabaseController obj = AccommodatordatabaseController();
}
