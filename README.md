# Scanly – QR Code Scanner

<p align="center">
  <strong>A Simple, Fast & Modern QR Code Scanner App</strong>
</p>

Scanly is a modern QR Code Scanner application built with Flutter. It provides a clean user interface and a smooth scanning experience, allowing users to scan QR codes, view results, open website links, and manage their recent scan history.

## ✨ Features

- 📷 Real-time QR Code Scanning
- ⚡ Fast and Simple Scanning Experience
- 🔦 Flashlight / Torch Control
- 🔄 Switch Between Front and Rear Cameras
- 🌐 Automatically Detect Website URLs
- 🔗 Open Scanned Website Links
- 📋 Copy Scanned Results
- 🕘 Recent Scan History (Latest 10 Scans)
- 🗑️ Delete Individual History Items
- 🧹 Clear All Scan History
- 🌙 Modern Dark UI

## 🛠️ Technologies Used

- Flutter
- Dart
- Provider – State Management
- Clean Architecture
- Mobile Scanner – QR Code Scanning
- SharedPreferences – Local Data Storage
- GetIt – Dependency Injection
- URL Launcher – Opening Website Links

## 🏗️ Architecture

Scanly follows Clean Architecture principles to maintain separation of concerns and improve code maintainability.

```text
lib/
├── core/
│   ├── constants/
│   ├── di/
│   └── theme/
│
├── features/
│   ├── scanner/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   └── history/
│       ├── data/
│       ├── domain/
│       └── presentation/
│
└── main.dart
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or VS Code

### Installation

1. Clone the repository:

```bash
git clone https://github.com/YOUR_USERNAME/scanly.git
```

2. Navigate to the project directory:

```bash
cd scanly
```

3. Install dependencies:

```bash
flutter pub get
```

4. Run the application:

```bash
flutter run
```

## 📱 App Screenshots

<!-- Add your screenshots here -->

| Scanner Screen | Scan Result | Scan History |
|---|---|---|
| Add Screenshot | Add Screenshot | Add Screenshot |

## 🔮 Future Improvements

- Animated Scanning Interface
- Improved Scanning Performance
- Additional QR Code Content Type Detection

## 👨‍💻 Developer

**Md. Baktear Uden Marjan**

Flutter App Developer

- GitHub: [Marjan-maxa](https://github.com/Marjan-maxa)

## 📄 License

This project is developed for learning and portfolio purposes.

---

<p align="center">
  Made with ❤️ using Flutter
</p>





## 📱 App Screenshots

| Scanner Screen | Scan Result | Scan History |
|:---:|:---:|:---:|
| <img src="screenshots/scanner.png" width="220"/> | <img src="screenshots/result.png" width="220"/> | <img src="screenshots/history.png" width="220"/> |

