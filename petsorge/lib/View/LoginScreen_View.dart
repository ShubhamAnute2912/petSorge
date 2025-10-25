import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:superx/Controller/user_controller.dart';
import 'package:superx/View/accommodator_list_view.dart';
import 'package:superx/View/DoctorHomeScreen_View.dart';
import 'package:superx/View/SignUpScreen_Part1_View.dart';
import 'package:superx/View/TrainerHomeScreen_View.dart';
import 'package:superx/View/petParentDashboard_View.dart';
import '../Controller/LoginScreen_Controller.dart';

class PetSorgeLoginPage extends StatefulWidget {
  PetSorgeLoginPage({super.key});
  late String userType;

  userDefinedPetSorgeLoginPage(String userType){
    this.userType = userType;
    
  }

  @override
  State<PetSorgeLoginPage> createState() => _PetSorgeLoginPageState();
}

PetSorgeLoginPage pt =PetSorgeLoginPage();


class _PetSorgeLoginPageState extends State<PetSorgeLoginPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _animation;
  final LoginController _loginController = LoginController();
        UserController userController = UserController();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _animation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    ));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _loginController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// 🐶 Background Image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/new4.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          /// 🌫️ Glassmorphic Login Box
          Align(
            alignment: Alignment.bottomCenter,
            child: SlideTransition(
              position: _animation,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 30),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.35),
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
                      border: Border.all(color: Colors.white.withOpacity(0.2)),
                    ),
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: EdgeInsets.only(
                              bottom: MediaQuery.of(context).viewInsets.bottom, // adjusts when keyboard opens
                              left: 5,
                              right: 5,
                              top: 30,
                            ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Center(
                              child: Text(
                                "Welcome Back ",
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(height: 25),
                        
                            /// ✉️ Email Field
                            TextField(
                              controller: _loginController.emailController,
                              decoration: const InputDecoration(
                                labelText: "Email",
                                labelStyle: TextStyle(color: Colors.white),
                                prefixIcon: Icon(Icons.email_outlined, color: Colors.white),
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(color: Colors.white),
                                ),
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(color: Colors.white, width: 2),
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                        
                            /// 🔒 Password Field
                            TextField(
                              controller: _loginController.passwordController,
                              obscureText: true,
                              decoration: const InputDecoration(
                                labelText: "Password",
                                labelStyle: TextStyle(color: Colors.white),
                                prefixIcon: Icon(Icons.lock_outline, color: Colors.white),
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(color: Colors.white),
                                ),
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(color: Colors.white, width: 2),
                                ),
                              ),
                            ),
                            const SizedBox(height: 30),
                        
                            /// 🔘 Login Button
                            Center(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 100,
                                    vertical: 15,
                                  ),
                                  elevation: 5,
                                ),
                                onPressed: () {
                                  // if(pt.userType == "Accommodator"){
                                  //   Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context){return AccommodatorHomeScreen();}), (route)=>false);
                                  // }else if(pt.userType == "Pet Parent"){
                                  //   Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context){return PetParentHomeScreen();}), (route)=>false);
                                  // }else if(pt.userType == "Trainer"){
                                  //   Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context){return trainerHomeScreenPage();}), (route)=>false);
                                  // }else{
                                  //   Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context){return DoctorHomeScreen();}), (route)=>false);
                                  // }
                             
                                _loginController.login(context);
                          },
                                child: const Text(
                                  "Login",
                                  style: TextStyle(fontSize: 18, color: Colors.black),
                                ),
                              ),
                            ),
                        
                            const SizedBox(height: 20),
                        
                            /// 🔽 OR Divider
                            Row(
                              children: const [
                                Expanded(child: Divider(color: Colors.white, thickness: 1)),
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 8),
                                  child: Text("OR", style: TextStyle(color: Colors.white)),
                                ),
                                Expanded(child: Divider(color: Colors.white, thickness: 1)),
                              ],
                            ),
                        
                            const SizedBox(height: 15),
                        
                            /// 🟤 Alternative Login Options
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CircleAvatar(
                                  radius: 25,
                                  backgroundColor: Colors.white,
                                  child: IconButton(
                                    icon: const FaIcon(FontAwesomeIcons.google, color: Colors.blue),
                                    onPressed: () {},
                                  ),
                                ),
                                const SizedBox(width: 25),
                                CircleAvatar(
                                  radius: 25,
                                  backgroundColor: Colors.white,
                                  child: IconButton(
                                    icon: const Icon(Icons.phone_android, color: Colors.green),
                                    onPressed: () {},
                                  ),
                                ),
                              ],
                            ),
                            //const SizedBox(height: 10),
                        
                            /// 🧾 Forgot Password
                            Row(
                              children: [

                                TextButton(
                                    onPressed: () {},
                                    child: const Text(
                                      "Forgot Password?",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ),
                                  SizedBox(width:50),
                                  // Spacer(),
                                  // Divider(),
                                
                                Expanded(
                                  child: GestureDetector(
                                  child: Text("Don't have an account? Sign Up",style: TextStyle(color: Colors.white),),
                                  onTap: (){Navigator.of(context).push(MaterialPageRoute(builder: (context)=>SignUpPart1View()));},),
                                ),
                              ],
                            ),
                        
                            // Center(
                            //   child: GestureDetector(
                            //     child: Text("Don't have an account? Sign Up",style: TextStyle(color: Colors.white),),
                            //     onTap: (){Navigator.of(context).push(MaterialPageRoute(builder: (context)=>SignUpPart1View()));},),
                            // ),
                        
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
