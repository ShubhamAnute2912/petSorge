# 🐾 PetSorge – Pet Care & Management Application

**PetSorge** is a Flutter-based pet care platform designed to connect pet parents with veterinary doctors, pet trainers, and pet accommodation providers. It aims to make pet healthcare, service discovery, and pet management easier through a single mobile application.

## ✨ Key Features

### 👤 Pet Parent
- User registration and login.
- Manage personal and pet profiles.
- Search and discover veterinary doctors.
- Explore pet trainers and accommodation providers.
- Book appointments and service sessions.
- Track pet health information.
- Manage vaccination schedules.
- Receive notifications.
- AI-powered Pet Health Assistant.

### 🩺 Veterinary Doctor
- Doctor registration and profile management.
- Manage professional information.
- View pet parent information.
- Manage appointments and bookings.
- Doctor dashboard.

### 🏋️ Pet Trainer
- Trainer registration and profile management.
- Manage training services.
- View and manage training schedules.
- Receive booking notifications.

### 🏠 Pet Accommodation Provider
- Accommodation provider registration.
- Manage accommodation profiles.
- Display available services.
- Manage bookings and schedules.
- Receive notifications.

### 🛡️ Admin Dashboard
- Dashboard for platform management.
- Manage pet parents.
- Manage doctors.
- Manage trainers.
- Manage accommodation providers.
- View platform statistics.

### 🤖 AI Pet Health Assistant
- AI-powered conversational assistant.
- Helps pet owners understand common pet health concerns.
- Provides general pet care information.
- Uses Google's Gemini API.

*The AI assistant is intended for general informational support and does not replace professional veterinary diagnosis or treatment.*

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| Flutter | Cross-platform application development |
| Dart | Programming language |
| Firebase Authentication | User authentication |
| Cloud Firestore | Database |
| Firebase Storage | File and image storage |
| Google Gemini API | AI-powered pet health assistant |
| Provider | State management |
| Google Fonts | Typography |
| Lottie | Animations |
| FL Chart | Dashboard visualizations |

## 🏗️ Project Architecture

The project follows an MVC-inspired structure to separate application responsibilities.

```text
lib/
│
├── Controller/
│   ├── LoginScreen_Controller.dart
│   ├── SignUpScreen_Controller.dart
│   ├── chatHealthAssistant_controller.dart
│   └── ...
│
├── Model/
│   ├── LoginScreen_Model.dart
│   ├── chatHealthAssistant_model.dart
│   └── ...
│
├── View/
│   ├── LoginScreen_View.dart
│   ├── petParentDashboard_View.dart
│   ├── DoctorHomeScreen_View.dart
│   ├── TrainerHomeScreen_View.dart
│   ├── AccommodatorHomeScreen_View.dart
│   ├── admin_dashboard_view.dart
│   └── ...
│
├── Extra/
│
└── main.dart
```

## 🚀 Getting Started

### Prerequisites

Make sure you have installed:

- Flutter SDK
- Dart SDK
- Android Studio or Visual Studio Code
- Git
- A Firebase project

### 1. Clone the Repository

```bash
git clone https://github.com/ShubhamAnute2912/petSorge.git
```

### 2. Navigate to the Project

```bash
cd petSorge
```

### 3. Install Dependencies

```bash
flutter pub get
```

### 4. Configure Firebase

Create a Firebase project and configure Firebase for your Flutter application.

You need to configure:

- Firebase Authentication
- Cloud Firestore
- Firebase Storage

Use FlutterFire CLI if you want to generate platform-specific Firebase configuration:

```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

Make sure Firebase initialization in `main.dart` matches your generated configuration.

### 5. Configure Gemini API Securely

The AI assistant uses Google's Gemini API.

**Security note:** Never commit your actual Gemini API key to GitHub or hardcode it in Flutter source files.

For production, route Gemini requests through a secure backend, such as Firebase Cloud Functions, and store the key in Firebase Secret Manager.

### 6. Run the Application

```bash
flutter run
```

## 📦 Important Dependencies

Some of the major packages used in the project:

```yaml
firebase_core
firebase_auth
cloud_firestore
firebase_storage
google_generative_ai
provider
google_fonts
image_picker
file_picker
lottie
flutter_animate
fl_chart
smooth_page_indicator
```

## 🔐 Security

- Firebase Authentication for user authentication.
- Firebase security rules should restrict access to authorized users.
- API keys and private credentials must not be committed to the repository.
- Gemini API requests should be routed through a protected backend for production deployment.

## 🔮 Future Enhancements

- Improved AI-based pet health assistance.
- Enhanced appointment and booking management.
- Real-time communication between pet parents and service providers.
- Advanced pet health monitoring.
- Improved location-based service discovery.
- Secure payment gateway integration.
- More personalized pet care recommendations.

## 👨‍💻 Developer

**Shubham Anute**

- GitHub: [@ShubhamAnute2912](https://github.com/ShubhamAnute2912)
- Project: [PetSorge](https://github.com/ShubhamAnute2912/petSorge)

## 📌 Project Status

PetSorge is an ongoing development project. Features and improvements are being added progressively.

---

**Made with ❤️ using Flutter and Firebase.**
