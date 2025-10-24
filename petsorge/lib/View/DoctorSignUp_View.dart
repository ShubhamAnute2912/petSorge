import 'dart:developer';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:path/path.dart';
import 'package:path/path.dart' as path;
import 'package:superx/Controller/DoctorDatabase_controller.dart';
import 'package:superx/Extra/Dialogue.dart';
import 'package:superx/Model/DoctorDatabase_model.dart';

import 'package:superx/View/LoginScreen_View.dart';
import 'package:superx/View/SignUpScreen_Part1_View.dart';

class DoctorsignupView extends StatefulWidget {
  const DoctorsignupView({super.key});

  @override
  State<DoctorsignupView> createState() => _DoctorsignupViewState();
}

class _DoctorsignupViewState extends State<DoctorsignupView>
    with TickerProviderStateMixin {
  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);
  static const Color buttonColor = Color.fromARGB(255, 174, 136, 95);

  // Controllers
  TextEditingController specializationController = TextEditingController();
  TextEditingController clinicController = TextEditingController();
  TextEditingController regIDController = TextEditingController();
  TextEditingController expYearsController = TextEditingController();

  // Files
  File? profileImage;
  File? certificateFile;
  // File? facilityPhoto;

  FirebaseStorage firebaseStorage = FirebaseStorage.instance;

  String? profileImagePath;
  String? profileImageName;

  bool isSubmitting = false;

  String? certificateName;
  String? certificatePath;

  // Animation + progress state
  double progressValue = 0.0;
  bool allFieldsFilled = false;
  bool fileUploaded = false;

  final ImagePicker _picker = ImagePicker();

  String? email=SignUpPart1ViewState.sharedEmail;
  String? password=SignUpPart1ViewState.sharedPassword;
  String name=SignUpPart1ViewState.sharedName!;
  String address=SignUpPart1ViewState.sharedAddress!;
  String city=SignUpPart1ViewState.shardeCity!;
  String state=SignUpPart1ViewState.sharedState!;
  String userType=SignUpPart1ViewState.sharedUserType!;
  @override
  void initState() {
    super.initState();
    // Track progress dynamically
    specializationController.addListener(updateProgress);
    clinicController.addListener(updateProgress);
    regIDController.addListener(updateProgress);
    expYearsController.addListener(updateProgress);
  }

  void updateProgress() {
    int filled = 0;
    if (specializationController.text.isNotEmpty) filled++;
    if (clinicController.text.isNotEmpty) filled++;
    if (regIDController.text.isNotEmpty) filled++;
    if (expYearsController.text.isNotEmpty) filled++;
    if (profileImage != null) filled++;
    if (certificateFile != null) filled++;

    double newProgress = filled / 6.0;
    setState(() {
      progressValue = newProgress;
      allFieldsFilled = newProgress == 1.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      // floatingActionButton: FloatingActionButton(
      //   backgroundColor: primaryColor,
      //   onPressed: () {},
      //   child: const Icon(Icons.medical_services_outlined, color: Colors.white),
      // ).animate().scale(duration: 400.ms, curve: Curves.easeOutBack),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "Hello, Doctor",
          style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
        ),
        //centerTitle: true,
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
          children: [
            // 🔹 Linear progress indicator
            LinearProgressIndicator(
              value: progressValue,
              backgroundColor: Colors.grey[300],
              color: primaryColor,
              minHeight: 6,
              borderRadius: BorderRadius.circular(10),
            ).animate().fadeIn(duration: 400.ms),

            const SizedBox(height: 25),

            // 🔹 Profile Image
            GestureDetector(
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

            const SizedBox(height: 18),

            // 🔹 Your existing redundant text fields
            Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: TextFormField(
                controller: specializationController,
                decoration: InputDecoration(
                  labelText: "Enter Specialization",
                  filled: true,
                  fillColor: const Color(0xFFFFF1E0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: TextFormField(
                controller: clinicController,
                decoration: InputDecoration(
                  labelText: "Enter Clinic Name",
                  filled: true,
                  fillColor: const Color(0xFFFFF1E0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: TextFormField(
                controller: regIDController,
                decoration: InputDecoration(
                  labelText: "Enter Registration ID",
                  filled: true,
                  fillColor: const Color(0xFFFFF1E0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: TextFormField(
                controller: expYearsController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Enter Years of Experience",
                  filled: true,
                  fillColor: const Color(0xFFFFF1E0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // 🔹 Upload Degree button with animation
            ElevatedButton.icon(
              onPressed: () async {
                await pickDocument(isCertificate: true);
                if (certificateFile != null) {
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
              label: Text(fileUploaded
                  ? "Uploaded!"
                  : "Upload Degree Certificate"),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15)),
              ),
            ),

            const SizedBox(height: 20),

            // 🔹 Animated Submit Button
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 600),
              transitionBuilder: (child, animation) =>
                  ScaleTransition(scale: animation, child: child),
              child: isSubmitting
                  ? Container(
                      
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
                      
                      onPressed: () async{
                      //   try {
                      //    await SignUpPart1ViewState.signup(email: email!,password: password!);
                      //   log(email!);
                      //   showSimpleDialog(context,title:"signup completed",message:"User Signup Successfully",Color: Colors.green);
                      //  } on FirebaseAuthException catch(e) {
                      //   if(e.code=="weak-password"){
                      //   showSimpleDialog(context,title:"Error",message:"Password should be at least 6 characters"  );
                      //   }else{
                      //     showSimpleDialog(context,title:"Error",message:"Enter valid data"  );
                      //   }
                      //  }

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
                    await uploadCertificateImage();
    
                    profileImageUrl = await getProfileImageurl();
                    certificateUrl = await getCertificateurl();
                    // collection
                    addDoctor();
                     Navigator.pop(context);

                     showSimpleDialog(
                     context,
                     title: "Signup Successful ",
                     message: "Welcome Doctor!",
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
                   key: const ValueKey("submit"),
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

  Future<void> pickDocument({required bool isCertificate}) async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
      );
      if (result != null && result.files.single.path != null) {
        if (isCertificate) {
          certificateFile = File(result.files.single.path!);

          certificatePath=certificateFile!.path;
          log("$profileImagePath");
          certificateName = path.basename(certificateFile!.path) + DateTime.now().toString();
          log("$profileImageName");

        } 
        // else {
        //   facilityPhoto = File(result.files.single.path!);
        // }
      }
    } catch (e) {
      debugPrint("Error picking document: $e");
    }
  }

  void handleSubmit() async {
    setState(() => isSubmitting = true);

    await Future.delayed(1.seconds);
    // Simulate navigation after success
    await Future.delayed(800.ms);

    if (mounted) {      
      Navigator.of(context as BuildContext).pushReplacement(MaterialPageRoute(builder: (context)=>PetSorgeLoginPage()));
    }
  }

  Future<void>uploadProfileImage()async{
    await firebaseStorage.ref().child(profileImageName!).putFile(File(profileImagePath!));

  }

  Future<String>getProfileImageurl()async{
    String profileUrl =await firebaseStorage.ref().child(profileImageName!).getDownloadURL();
    return profileUrl;
  }

  Future<void>uploadCertificateImage()async{
    await firebaseStorage.ref().child(profileImageName!).putFile(File(profileImagePath!));

  }

  Future<String>getCertificateurl()async{
    String profileUrl =await firebaseStorage.ref().child(profileImageName!).getDownloadURL();
    return profileUrl;
  }

  void addDoctor()async{
    profileImageUrl = await getProfileImageurl();
    certificateUrl = await getCertificateurl();

    Doctor dc = Doctor(
      name: name, 
      email: email!, 
      password: password!, 
      address: address, 
      state: state, 
      city: city, 
      userType: userType, 
      specialization: specializationController.text.trim(), 
      clinicName: clinicController.text.trim(), 
      registrationId: regIDController.text.trim(), 
      experienceYears: expYearsController.text.trim(), 
      profileImage: profileImageUrl!, 
      certificate: certificateUrl!
      );

      obj.addDoctor(dc);

  }

  String? profileImageUrl;
  String? certificateUrl;
  DoctordatabaseController obj = DoctordatabaseController();
}
