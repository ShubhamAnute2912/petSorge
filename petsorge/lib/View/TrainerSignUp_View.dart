import 'dart:developer';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:superx/Controller/TrainerDatabase_controller.dart';
import 'package:superx/Extra/Dialogue.dart';
import 'package:superx/Model/TrainerDatabase_model.dart';
import 'package:superx/View/LoginScreen_View.dart';
import 'package:superx/View/SignUpScreen_Part1_View.dart';

class TrainersignupView extends StatefulWidget {
  const TrainersignupView({super.key});

  @override
  State<TrainersignupView> createState() => _TrainersignupViewState();
}

class _TrainersignupViewState extends State<TrainersignupView>
    with TickerProviderStateMixin {
  static const Color primaryColor = Color(0xFFF7B267);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);
  static const Color buttonColor = Color.fromARGB(255, 174, 136, 95);
   // SignUpPart1ViewState signUpPart1Viewobj = SignUpPart1ViewState();
   String? email=SignUpPart1ViewState.sharedEmail;
  String? password=SignUpPart1ViewState.sharedPassword;
  String name=SignUpPart1ViewState.sharedName!;
  String address=SignUpPart1ViewState.sharedAddress!;
  String city=SignUpPart1ViewState.shardeCity!;
  String state=SignUpPart1ViewState.sharedState!;
  String userType=SignUpPart1ViewState.sharedUserType!;

  String? profileUrl;
  String? certificateUrl;

  TrainerdatabaseController trainerdatabaseController=TrainerdatabaseController();
  // 🔹 Controllers
  TextEditingController expertiseAreaController = TextEditingController();
  TextEditingController experienceController = TextEditingController();
  TextEditingController trainingStyleController = TextEditingController();
  TextEditingController priceController = TextEditingController();

  // 🔹 File variables
  File? trainingCertificate;
  File? profileImage;

  // 🔹 Progress + state flags
  double progressValue = 0.0;
  bool allFieldsFilled = false;
  bool isSubmitting = false;
  bool fileUploaded = false;

  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    expertiseAreaController.addListener(updateProgress);
    experienceController.addListener(updateProgress);
    trainingStyleController.addListener(updateProgress);
    priceController.addListener(updateProgress);
  }

  void updateProgress() {
    int filled = 0;
    if (expertiseAreaController.text.isNotEmpty) filled++;
    if (experienceController.text.isNotEmpty) filled++;
    if (trainingStyleController.text.isNotEmpty) filled++;
    if (priceController.text.isNotEmpty) filled++;
    if (trainingCertificate != null) filled++;

    double newProgress = filled / 5.0;
    setState(() {
      progressValue = newProgress;
      allFieldsFilled = newProgress == 1.0;
    });
  }
  FirebaseStorage firebaseStorage = FirebaseStorage.instance;
  String? profileImagePath;
  String? profileImageName;
    String? certificateImagePath;
  String? certificateImageName;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "Hello, Trainer",
          style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
        ),
        actions: [
          TextButton(
            onPressed: () { Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => PetSorgeLoginPage()),
              (route) => false,
            );},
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

            // 🔹 Profile picture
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

            const SizedBox(height: 25),

            // 🔹 Expertise Area
            Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: TextFormField(
                controller: expertiseAreaController,
                decoration: InputDecoration(
                  labelText: "Enter Expertise Area",
                  filled: true,
                  fillColor: const Color(0xFFFFF1E0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            // 🔹 Years of Experience
            Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: TextFormField(
                controller: experienceController,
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

            // 🔹 Training Style
            Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: TextFormField(
                controller: trainingStyleController,
                decoration: InputDecoration(
                  labelText: "Enter Training Style",
                  filled: true,
                  fillColor: const Color(0xFFFFF1E0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                    
                  ),
                ),
              ),
            ),

            // 🔹 Price per Session
            Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: TextFormField(
                controller: priceController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Enter Price per Session (₹)",
                  filled: true,
                  fillColor: const Color(0xFFFFF1E0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 🔹 Upload Certification Button
            ElevatedButton.icon(
              onPressed: () async {
                await pickTrainingCertificate();
                if (trainingCertificate != null) {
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
                  fileUploaded ? "Uploaded!" : "Upload Training Certification"),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15)),
              ),
            ),

            const SizedBox(height: 25),

            // 🔹 Submit Button with animation
            Center(
              child: AnimatedSwitcher(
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
                      // onPressed: () async{
                      //                   
                      //  try {
                      //       uploadProfileImage();
                      
                      //     uploadcertificateImage();
                         
                      //    log("$profileUrl");
                      //   addTrainer();
                      //    await SignUpPart1ViewState.signup(email: email!,password: password!);
                       
                      //   log(email!);
                      //   showSimpleDialog(context,title:"signup completed",message:"User Signup Successfully",Color: Colors.green);
                      //   Navigator.of(context).pop();
                      //  } on FirebaseAuthException catch(e) {
                      //   if(e.code=="weak-password"){
                      //   showSimpleDialog(context,title:"Error",message:"Password should be at least 6 characters"  );
                      //   }else{
                      //     showSimpleDialog(context,title:"Error",message:"Enter valid data"  );
                      //   }
                      //  }
                     // }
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
                     await uploadcertificateImage();
    
                     profileUrl = await getProfileImageurl();
                    certificateUrl = await getcertificateImageurl();
                    // collection
                    addTrainer();
                     Navigator.pop(context);

                     showSimpleDialog(
                     context,
                     title: "Signup Successful ",
                     message: "Welcome Trainer!",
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
            ),
          ],
        ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2, end: 0),
      ),
    );
  }

  // 🔹 Pick Profile Image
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
      debugPrint("Error picking profile image: $e");
    }
  }

  // 🔹 Pick Training Certificate Image
  Future<void> pickTrainingCertificate() async {
    try {
      final XFile? pickedFile =
      await _picker.pickImage(source: ImageSource.gallery);
      if(pickedFile!= null){
        trainingCertificate = File(pickedFile.path);
         certificateImagePath=pickedFile.path;
        log("$certificateImagePath");
        certificateImageName=pickedFile.name + DateTime.now().toString();
        log("$certificateImageName");
        setState(() {});
      }
    } catch (e) {
      debugPrint("Error picking training certificate: $e");
    }
  }

  // 🔹 Handle Submit
  void handleSubmit() async {
    //signUpPart1Viewobj.signup(email: email!,password: password!);
    setState(() => isSubmitting = true);
    await Future.delayed(1.seconds);

    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => PetSorgeLoginPage()),
      );
    }
  }
  Future<void>uploadProfileImage()async{
    await firebaseStorage.ref().child(profileImageName!).putFile(File(profileImagePath!));

  }
  Future<String>getProfileImageurl()async{
    String profileUrl =await  firebaseStorage.ref().child(profileImageName!).getDownloadURL();
    return profileUrl;
  }
   Future<void>uploadcertificateImage()async{
    await firebaseStorage.ref().child(certificateImageName!).putFile(File(certificateImagePath!));
  }
  Future<String>getcertificateImageurl()async{
    String certificateUrl =await  firebaseStorage.ref().child(certificateImageName!).getDownloadURL();
  return certificateUrl;
  }


  void addTrainer()async{
    profileUrl= await getProfileImageurl();
    certificateUrl=await getcertificateImageurl();
    Trainer trainer=Trainer(
      name: name,
      email: email!,
      address: address,
      state: state,
      city: city,
      userType: userType,
      expertiseArea: expertiseAreaController.text.trim(),
      experience: experienceController.text.trim(),
      price: priceController.text.trim(),
      profileImage:profileUrl! ,
      certificate: certificateUrl!
    );
    trainerdatabaseController.addTrainers(trainer);
  }

  void dispose(){
    experienceController.clear();
    expertiseAreaController.clear();
    priceController.clear();
  }

}
