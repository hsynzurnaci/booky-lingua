# English Learning App (Bookky) 📚

A comprehensive English language learning mobile application built with Flutter, featuring interactive reading, listening, speaking practice, translation, and gamification features.

## 🌟 Features

- **📖 Reading & Listening**: Interactive book reading with audio playback
- **🌐 AI Translation**: Word and sentence translation using AWS Translate
- **🎤 Speaking Bot**: AI-powered speaking practice and conversation
- **🎵 Music Integration**: Learn English through song lyrics analysis
- **📰 News Reading**: Read news articles at different difficulty levels
- **🏆 Gamification**: Earn points, badges, and compete on leaderboards
- **📊 Statistics**: Track your learning progress and achievements
- **👤 User Profiles**: Personalized learning experience
- **☁️ Cloud Sync**: Sync your data across devices with AWS Amplify

## 🛠️ Tech Stack

- **Framework**: Flutter (Dart)
- **Backend**: AWS Amplify
- **Authentication**: AWS Cognito
- **Storage**: AWS S3
- **AI Services**: AWS Translate, AWS Polly (via Amplify Predictions)

## 📋 Requirements

See [REQUIREMENTS.md](REQUIREMENTS.md) for detailed system requirements and dependencies.

## 🚀 Getting Started

### Prerequisites

1. **Flutter SDK** (3.8.1 or higher)
   ```bash
   flutter --version
   ```

2. **Dart SDK** (included with Flutter)

3. **Platform-specific requirements**:
   - **Android**: Android Studio, Android SDK
   - **iOS**: Xcode (macOS only)
   - **Web**: Chrome (for testing)
   - **Windows**: Visual Studio with C++ tools
   - **Linux**: CMake, GTK development libraries
   - **macOS**: Xcode

4. **AWS Account** (for Amplify services)
   - AWS Cognito (Authentication)
   - AWS S3 (Storage)
   - AWS Translate & Polly (Predictions)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/hsynzurnaci/english-learning-app.git
   cd english-learning-app
   ```

2. **Navigate to Flutter app directory**
   ```bash
   cd src/flutter/bookky_app
   ```

3. **Install dependencies**
   ```bash
   flutter pub get
   ```

4. **Configure AWS Amplify**
   - Set up AWS Amplify in your project
   - Configure `amplifyconfiguration.dart` with your AWS credentials
   - Run `amplify init` if needed

5. **Run the app**
   ```bash
   flutter run
   ```

## 📱 Platform Support

- ✅ Android
- ✅ iOS
- ✅ Web
- ✅ Windows
- ✅ Linux
- ✅ macOS

## 📦 Dependencies

### Main Dependencies
- `flutter` (SDK)
- `amplify_flutter: ^2.6.0`
- `amplify_auth_cognito: ^2.6.0`
- `amplify_storage_s3: ^2.6.0`
- `curved_navigation_bar: ^1.0.3`
- `file_picker: ^8.0.3`
- `http: ^1.2.2`
- `cupertino_icons: ^1.0.8`

### Dev Dependencies
- `flutter_test` (SDK)
- `flutter_lints: ^6.0.0`
- `build_runner: ^2.4.11`

## 🏗️ Project Structure

```
english-learning-app/
├── src/
│   └── flutter/
│       └── bookky_app/
│           ├── lib/
│           │   ├── screens/          # App screens
│           │   ├── widgets/          # Reusable widgets
│           │   ├── services/         # Business logic services
│           │   └── main.dart         # App entry point
│           ├── android/              # Android platform code
│           ├── ios/                  # iOS platform code
│           ├── web/                  # Web platform code
│           ├── windows/              # Windows platform code
│           ├── linux/                # Linux platform code
│           ├── macos/                # macOS platform code
│           ├── assets/               # Images, fonts, etc.
│           ├── amplify/              # AWS Amplify configuration
│           └── pubspec.yaml          # Flutter dependencies
└── README.md
```

## 🔧 Configuration

### AWS Amplify Setup

1. Install Amplify CLI globally:
   ```bash
   npm install -g @aws-amplify/cli
   ```

2. Configure Amplify:
   ```bash
   amplify configure
   ```

3. Initialize Amplify in the project:
   ```bash
   cd src/flutter/bookky_app
   amplify init
   ```

4. Add required services:
   ```bash
   amplify add auth
   amplify add storage
   amplify add predictions
   ```

5. Deploy:
   ```bash
   amplify push
   ```

## 🧪 Testing

Run tests with:
```bash
flutter test
```

## 📝 Building for Production

### Android
```bash
flutter build apk --release
# or
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
```

### Windows
```bash
flutter build windows --release
```

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 👨‍💻 Author

**hsynzurnaci**

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- AWS Amplify for backend services
- All open-source contributors

## 📞 Support

For support, please open an issue in the GitHub repository.

---

Made with ❤️ using Flutter

