import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
// Note: This path assumes admin_model.dart is in the parent directory's Models folder
import '../Model/admin_model.dart'; 
// Note: In a real app, Firebase initialization and fetching would happen here.

class AdminController extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  // --- STATE (Properties that hold the data/configuration of the dashboard) ---
  bool _isDarkMode = false;
  int _selectedTabIndex = 0;
  bool isLoading = true;

  int accommodatorCount = 0;
  int trainerCount = 0;
  int doctorCount = 0;
  int petParentCount = 0;
  
  // Mock Data (Replace this entire block with your a listeners/streams)
  AdminStats _stats = AdminStats(
    totalAccommodators: 12,
    totalPetParents: 85,
    totalTrainers: 5,
    totalBookings: 150, totalDoctors: 12,
  );

  List<AccommodatorList> _accommodators = [];
  
  List<PetParentList> _parents = [];
  
  List<TrainerList> _trainers = [  ];

  // 🩺 NEW: Doctor data
  List<DoctorList> _doctors = [];

  Future<void> toggleDoctorVerification(String doctorId, bool isVerified) async {
  try {
    await FirebaseFirestore.instance
        .collection('Doctors')
        .doc(doctorId)
        .update({'isVerified': isVerified});

    // Update local list to reflect instantly
    final index = doctors.indexWhere((doc) => doc.id == doctorId);
    if (index != -1) {
      doctors[index].isVerified = isVerified;
      notifyListeners();
    }
  } catch (e) {
    debugPrint("Error updating verification status: $e");
  }
}


  Future<void> fetchAllCounts() async {
    try {
      final accSnap = await _firestore.collection('Accommodators').get();
      final trainSnap = await _firestore.collection('Trainers').get();
      final docSnap = await _firestore.collection('Doctors').get();
      final petSnap = await _firestore.collection('Parents').get();

      accommodatorCount = accSnap.docs.length;
      trainerCount = trainSnap.docs.length;
      doctorCount = docSnap.docs.length;
      petParentCount = petSnap.docs.length;

      notifyListeners();
    } catch (e) {
      debugPrint("Error fetching counts: $e");
    }
  }

  Future<void> toggleAccommodatorVerification(String id, bool newValue) async {
    try {
      await _firestore.collection('Accommodators').doc(id).update({
        'isVerified': newValue, // stored as string
      });

      // Update locally
      final index = accommodators.indexWhere((a) => a.id == id);
      if (index != -1) {
        accommodators[index].isVerified = newValue;
        notifyListeners();
      }

      log("Updated verification for $id → $newValue");
    } catch (e) {
      log("Error updating verification: $e");
    }
  }
    
  bool get isDarkMode => _isDarkMode;
  int get selectedTabIndex => _selectedTabIndex;
  AdminStats get stats => _stats;
 List<AccommodatorList> get accommodators => _accommodators;
  List<PetParentList> get parents => _parents;
  List<TrainerList> get trainers => _trainers;
  List<DoctorList> get doctors => _doctors; // ✅ added doctor getter

  // --- BUSINESS LOGIC / MUTATORS (The View calls these to trigger state changes) ---

  /// Toggles the dark mode setting and notifies listeners (the UI).
  void toggleDarkMode() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  /// Updates the selected tab index and notifies listeners.
  void onTabChanged(int index) {
    _selectedTabIndex = index;
    notifyListeners();
  }

  /// Simulates deleting an Accommodator from the local list.
  /// This is where the Firebase delete call would be implemented.
  void deleteAccommodator(String id) {
    _accommodators.removeWhere((acc) => acc.id == id);
    notifyListeners();
    // TODO: Implement actual Firebase delete call here
    debugPrint('Action: Deleted accommodator with ID: $id');
  }
void deleteParent(String id) async {
  try {
    // Delete from Firestore
    await _firestore.collection('Parents').doc(id).delete();

    // Remove locally
    _parents.removeWhere((parent) => parent.id == id);
    notifyListeners();

    debugPrint('✅ Deleted Pet Parent with ID: $id');
  } catch (e) {
    debugPrint('❌ Error deleting Pet Parent: $e');
  }
}



  /// Simulates adding a new Accommodator and updates the stats model.
  /// This is where the Firebase add call would be implemented.
  void addNewAccommodator(AccommodatorList newAcc) {
    _accommodators.add(newAcc);
    // Update the local stats model (in a real app, this would be reactive/streamed)
    _stats = AdminStats(
      totalAccommodators: _stats.totalAccommodators + 1,
      totalPetParents: _stats.totalPetParents,
      totalTrainers: _stats.totalTrainers,
      totalBookings: _stats.totalBookings,
       totalDoctors:_stats.totalDoctors ,
    );
    notifyListeners();
    // TODO: Implement actual Firebase add call here
    debugPrint('Action: Added new accommodator: ${newAcc.name}');
  }

  // --------------------------------------------------------------------
  // 🩺 DOCTOR MANAGEMENT METHODS
  // --------------------------------------------------------------------

   //Deletes a Doctor by ID.
   void deleteDoctor(String id) {
    _doctors.removeWhere((doc) => doc.id == id);
    notifyListeners();
    // TODO: Implement actual Firebase delete call here
    debugPrint('Action: Deleted doctor with ID: $id');
  }

  /// Adds a new Doctor to the list.
  void addNewDoctor(DoctorList newDoctor) {
    _doctors.add(newDoctor);
    notifyListeners();
    // TODO: Implement actual Firebase add call here
    debugPrint('Action: Added new doctor: ${newDoctor.name}');
  }
  
  final List<String> daysOfWeek = ["Monday",  "Tuesday",  "Wednesday",
      "Thursday",  "Friday",  "Saturday",  "Sunday"];

  // --------------------------------------------------------------------
  // 🔜 TODO: FIREBASE INTEGRATION METHODS
  // --------------------------------------------------------------------
  // Future<void> fetchDoctorsFromFirebase() async { ... }
  // Future<void> fetchAccommodatorsFromFirebase() async { ... }
   Future<void> fetchAccommodators() async {
  try {
    final snapshot = await _firestore.collection('Accommodators').get();

    _accommodators = snapshot.docs.map((doc) {
      final data = doc.data();

      return AccommodatorList(
        id: doc.id, 
        name: data['name']?.toString() ?? 'No Name',
        email: data['email']?.toString() ?? 'No Email',
        imageUrl: data['profileImageUrl']?.toString() ?? '',
        rating: data['rating']?.toString() ?? '4.5',
        distance: data['distance']?.toString() ?? '0.0',
        isVerified: data['isVerified'] ?? false,
        provideFood: data['provideFood'] ?? false,
        availableSpace: data['availableSpace'] ?? false,
        maxPetsAllowed: data['maxPetsAllowed']?.toString() ?? '0',
        availableTimeSlots: data['availableTimeSlots']?.toString() ?? 'N/A',
      );
    }).toList();

    log("✅ Accommodators fetched: ${_accommodators.length}");
  } catch (e, stack) {
    debugPrint("❌ Error fetching accommodators: $e");
    debugPrint("Stack trace: $stack");
  } finally {
    isLoading = false;
    notifyListeners();
  }
}

 Future<void> fetchDoctors() async {
  try {
    final snapshot = await _firestore.collection('Doctors').get();

    _doctors = snapshot.docs.map((doc) {
      final data = doc.data();

      // 🩺 Debug: print document data to see what's missing
      print("Doctor data: ${doc.data()}");

      return DoctorList(
        id: doc.id,
        name: data['name']?.toString() ?? 'Unknown',
        specialization: data['specialization']?.toString() ?? 'Not specified',
        rating: (data['rating']?.toString() ?? '4.5'),
        distance: (data['distance']?.toString() ?? '0.0'),
        email: data['email']?.toString() ?? 'Not provided',
        experienceYears: data['experienceYears']?.toString() ?? '0',
        registrationId: data['registrationId']?.toString() ?? 'N/A',
        clinicName: data['clinicName']?.toString() ?? 'Not provided',
        isVerified: data['isVerified']?? false,
        profileImageUrl: data['profileImageUrl']?.toString() ?? '',
      );
    }).toList();

    log("Doctors fetched: ${_doctors.length}");
  } catch (e, stack) {
    debugPrint("❌ Error fetching doctors: $e");
    debugPrint("Stack trace: $stack");
  } finally {
    isLoading = false;
    notifyListeners();
  }
}

  // Future<void> fetchTrainersFromFirebase() async { ... }
   Future<void> fetchPetParents() async {
    try {
      final snapshot = await _firestore.collection('Parents').get();

      _parents= snapshot.docs.map((doc) {
        final data = doc.data();
        
        return PetParentList(
          name: data['name'],
          parentProfileImage: data['profileImageUrl'],
          id: doc.id, 
          email: data["email"],
          address: data['address'],                    
          isVerified: data["isVerified"] ?? true, 
          );
      }).toList();
      log("fetch done");
    } catch (e) {
      debugPrint("Error fetching petPrents: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // Future<void> fetchPetParentsFromFirebase() async { ... }
  Future<void> fetchPetTrainers() async {
  try {
    final snapshot = await _firestore.collection('Trainers').get();

    _trainers = snapshot.docs.map((doc) {
      final data = doc.data();
      return TrainerList(
        id: doc.id,
        name: data['name'] ?? 'No Name',
        email: data['email'] ?? 'No Email', 
        expertiseArea:data['expertiseArea'],
        experience:data['experience'], 
        isVerified: data['isVerified']?? true,
        address: data['address'],
        profileImage: data['profileImageUrl'],
        
      );
    }).toList();

    log("PetTrainers fetched: ${_trainers.length}");
  } catch (e) {
    debugPrint("Error fetching PetParents: $e");
  } finally {
    isLoading = false;
    notifyListeners();
  }
}

}