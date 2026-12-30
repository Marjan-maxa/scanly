# Scanly – QR Code Scanner

<p align="center">
  <strong>A Simple, Fast & Modern QR Code Scanner App</strong>
</p>

<p align="center">
  A modern QR Code Scanner application built with Flutter, featuring a clean dark UI, fast scanning experience, and local scan history management.
</p>

---

## 📱 App Screenshots

| Scanner Screen | Scan Result | Scan History | App Logo |
|:---:|:---:|:---:|:---:|
| <img src="lib/scanly/screenshoots/scanner.jpeg" width="220"> | <img src="lib/scanly/screenshoots/result.jpeg" width="220"> | <img src="lib/scanly/screenshoots/history.jpeg" width="220"> | <img src="lib/scanly/screenshoots/logo.png" width="220"> |

## 📖 About the Project

Scanly is a modern QR Code Scanner application developed using Flutter and Dart.

The application allows users to scan QR codes in real time, instantly view scanned information, open website links, copy results, and manage their recent scan history.

Scanly focuses on simplicity, usability, and clean architecture to provide a smooth and organized user experience.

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
- 💾 Local Data Storage

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Flutter | Cross-platform UI Development |
| Dart | Programming Language |
| Provider | State Management |
| Clean Architecture | Project Architecture |
| Mobile Scanner | QR Code Scanning |
| SharedPreferences | Local Data Storage |
| GetIt | Dependency Injection |
| URL Launcher | Opening Website Links |

## 🏗️ Project Architecture

Scanly follows Clean Architecture principles to maintain separation of concerns, improve maintainability, and organize application logic.

```text
lib/
│
├── core/
│   ├── constants/
│   ├── di/
│   └── theme/
│
├── features/
│   │
│   ├── scanner/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   ├── models/
│   │   │   └── repositories/
│   │   │
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   ├── repositories/
│   │   │   └── usecases/
│   │   │
│   │   └── presentation/
│   │       ├── providers/
│   │       ├── screens/
│   │       └── widgets/
│   │
│   └── history/
│       ├── data/
│       │   ├── datasources/
│       │   ├── models/
│       │   └── repositories/
│       │
│       ├── domain/
│       │   ├── entities/
│       │   ├── repositories/
│       │   └── usecases/
│       │
│       └── presentation/
│           ├── providers/
│           ├── screens/
│           └── widgets/
│
└── main.dart
```

## 🚀 Getting Started

### Prerequisites

Before running this project, make sure you have installed:

- Flutter SDK
- Dart SDK
- Android Studio or VS Code
- Android Emulator or Physical Android Device

### Installation

**1. Clone the repository**

```bash
git clone https://github.com/Marjan-maxa/scanly.git
```

**2. Navigate to the project directory**

```bash
cd scanly
```

**3. Install dependencies**

```bash
flutter pub get
```

**4. Run the application**

```bash
flutter run
```

## 🔐 Permissions

Scanly requires camera permission to scan QR codes.

Please allow camera access when prompted by your device.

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
