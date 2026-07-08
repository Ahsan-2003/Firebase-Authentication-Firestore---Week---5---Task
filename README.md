# 🔐 Firebase Authentication & Firestore Demo

A production-ready Flutter application demonstrating Firebase Authentication and Cloud Firestore integration with Provider state management.

## 📌 Features

- ✅ Email/Password Authentication (Sign Up, Login, Logout)
- ✅ Cloud Firestore Integration (Store & Retrieve User Data)
- ✅ Provider State Management
- ✅ Modern Material Design 3 UI
- ✅ Form Validation & Error Handling
- ✅ Persistent User Sessions
- ✅ Loading States & User Feedback
- ✅ Security Best Practices

## 🏗️ Project Structure

```
lib/
├── main.dart                 # App entry point
├── screens/
│   ├── login_screen.dart     # Login UI
│   ├── signup_screen.dart    # Registration UI
│   └── profile_screen.dart   # User profile
├── services/
│   └── auth_service.dart     # Firebase services
└── models/
    └── user_model.dart       # User data model
```

## 🚀 Getting Started

### Prerequisites

```bash
Flutter SDK >= 3.0.0
Android Studio / VS Code
Firebase Account
```

### Installation

1. **Clone the repository**
```bash
git clone https://github.com/yourusername/firebase-auth-demo.git
cd firebase-auth-demo
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Configure Firebase**

Using FlutterFire CLI
```bash
dart pub global activate flutterfire_cli
flutterfire configure
# Select your Firebase project and platforms
```

4. **Enable Authentication**
- Go to Firebase Console → Authentication → Sign-in methods
- Enable **Email/Password** authentication

5. **Set up Firestore**
- Go to Firebase Console → Firestore Database
- Click "Create database"
- Start in **test mode** (for development)

6. **Run the app**
```bash
flutter run
```

## 🔒 Firestore Security Rules

For production, use these rules in Firebase Console → Firestore → Rules:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

## 🛠️ Common Issues & Solutions

### 1. "No user data found" error
- Check if Firestore has the `users` collection
- Verify your user document exists
- Check Firestore security rules

### 2. "Google services not found"
- Ensure `google-services.json` is in `android/app/`
- Run `flutter clean` and rebuild

### 3. Authentication fails
- Verify Email/Password is enabled in Firebase Console
- Check internet connection
- Validate email format

### 4. Kotlin compilation errors
```bash
flutter clean
rm -rf android/.gradle
flutter pub get
flutter run
```

## 📸 Screenshots

<!-- Add your screenshots here -->
| Login | Sign Up | Profile |
|-------|---------|---------|
|  <img width="428" height="1000" alt="image" src="https://github.com/user-attachments/assets/d21161fb-2d99-47d4-b23c-e2aee75a6c95" />|<img width="431" height="997" alt="image" src="https://github.com/user-attachments/assets/dbb3b6a7-1532-4553-aff9-4a4fea39945b" />|<img width="417" height="975" alt="image" src="https://github.com/user-attachments/assets/a1409b08-0181-493e-94c8-bdba1c90901b" />

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some feature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- [Flutter Firebase Docs](https://firebase.flutter.dev/)
- [Flutter Documentation](https://flutter.dev/docs)
- [Provider Package](https://pub.dev/packages/provider)

## 📞 Contact

Your Name - [your.email@example.com](mailto:your.email@example.com)

Project Link: [https://github.com/yourusername/firebase-auth-demo](https://github.com/yourusername/firebase-auth-demo)

---

## 📊 Badges

![Flutter](https://img.shields.io/badge/Flutter-3.0+-blue.svg)
![Firebase](https://img.shields.io/badge/Firebase-Latest-orange.svg)
![License](https://img.shields.io/badge/License-MIT-green.svg)
![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)

---

⭐ **Star this repo** if you found it helpful!  
🐛 **Report issues** for bug fixes and improvements.

---

*Built with ❤️ using Flutter & Firebase*
