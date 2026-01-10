# System Requirements - English Learning App

## 📋 Minimum System Requirements

### Development Environment

#### 1. Flutter SDK
- **Version**: 3.8.1 or higher
- **Download**: [flutter.dev](https://flutter.dev/docs/get-started/install)
- **Installation**: Follow official Flutter installation guide for your OS

#### 2. Dart SDK
- **Version**: Included with Flutter SDK
- **Required**: Dart 3.0.0 or higher

#### 3. Platform-Specific Requirements

##### Android Development
- **Android Studio**: Latest stable version
- **Android SDK**: API Level 21 (Android 5.0) or higher
- **JDK**: Java Development Kit 8 or higher
- **Minimum Android Version**: Android 5.0 (API 21)
- **Target Android Version**: Android 13 (API 33) or higher

##### iOS Development (macOS only)
- **Xcode**: 14.0 or higher
- **macOS**: macOS 12.0 (Monterey) or later
- **CocoaPods**: Latest version (`sudo gem install cocoapods`)
- **iOS Deployment Target**: iOS 12.0 or higher
- **Minimum iOS Version**: iOS 12.0

##### Web Development
- **Browser**: Chrome (recommended), Firefox, Safari, or Edge
- **Node.js**: 14.0 or higher (for some Flutter web tools)

##### Windows Development
- **Visual Studio**: 2019 or 2022 with "Desktop development with C++" workload
- **Windows SDK**: Latest version
- **Windows Version**: Windows 10 version 1903 or higher

##### Linux Development
- **Build Tools**: 
  - CMake 3.10 or higher
  - GTK 3.0 development libraries
  - pkg-config
  - Ninja build system
- **Example Install (Ubuntu/Debian)**:
  ```bash
  sudo apt-get install clang cmake ninja-build pkg-config libgtk-3-dev
  ```

##### macOS Development (Native macOS app)
- **Xcode**: 14.0 or higher
- **macOS**: macOS 12.0 (Monterey) or later
- **CocoaPods**: Latest version

### Cloud Services (AWS Amplify)

#### AWS Account Requirements
- **AWS Account**: Active AWS account
- **AWS CLI**: Latest version (`aws --version`)
- **AWS Amplify CLI**: Latest version
  ```bash
  npm install -g @aws-amplify/cli
  ```

#### Required AWS Services
1. **AWS Cognito** (Authentication)
   - User pools for user authentication
   - Identity pools for guest access (optional)

2. **Amazon S3** (Storage)
   - S3 bucket for file storage
   - IAM policies for read/write access

3. **AWS Translate** (Predictions)
   - Text translation service
   - Supported languages

4. **Amazon Polly** (Predictions)
   - Text-to-speech service
   - Voice synthesis

#### AWS Configuration Steps
1. Install AWS CLI and configure credentials:
   ```bash
   aws configure
   ```

2. Install Amplify CLI:
   ```bash
   npm install -g @aws-amplify/cli
   ```

3. Configure Amplify:
   ```bash
   amplify configure
   ```

## 📦 Flutter Dependencies

### Core Dependencies
```
flutter: SDK
dart: SDK
```

### Third-Party Packages
```
amplify_flutter: ^2.6.0
amplify_auth_cognito: ^2.6.0
amplify_storage_s3: ^2.6.0
curved_navigation_bar: ^1.0.3
file_picker: ^8.0.3
http: ^1.2.2
cupertino_icons: ^1.0.8
```

### Development Dependencies
```
flutter_test: SDK
flutter_lints: ^6.0.0
build_runner: ^2.4.11
```

## 🖥️ Hardware Requirements

### Minimum Development Machine
- **CPU**: Dual-core processor (2.0 GHz or higher)
- **RAM**: 8 GB (16 GB recommended)
- **Storage**: 20 GB free space
- **Display**: 1280x720 resolution

### Recommended Development Machine
- **CPU**: Quad-core processor (2.5 GHz or higher)
- **RAM**: 16 GB or more
- **Storage**: 50 GB free SSD space
- **Display**: 1920x1080 or higher

## 🌐 Network Requirements

- **Internet Connection**: Required for:
  - Installing Flutter packages (`flutter pub get`)
  - AWS Amplify services
  - Running the app (cloud features)
- **API Access**: 
  - AWS services endpoints
  - HTTP/HTTPS connectivity

## 🔧 Development Tools

### Recommended IDEs
- **VS Code** with Flutter extension
- **Android Studio** with Flutter plugin
- **IntelliJ IDEA** with Flutter plugin

### Essential Tools
- **Git**: Version control
- **Chrome/Edge**: For web testing
- **Android Emulator**: For Android testing
- **iOS Simulator**: For iOS testing (macOS only)

## 📱 Device Testing Requirements

### Android Devices
- Android 5.0 (API 21) or higher
- ARM or x86 processor
- 2 GB RAM minimum

### iOS Devices
- iOS 12.0 or higher
- iPhone 6s or newer
- iPad (5th generation) or newer

## 🔐 Security Requirements

### AWS Credentials
- Never commit AWS credentials to repository
- Use environment variables or secure credential storage
- Rotate credentials regularly

### API Keys
- Store sensitive keys securely
- Use AWS Amplify configuration files (not in source control)
- Implement proper IAM policies

## 📚 Additional Resources

### Documentation
- [Flutter Documentation](https://docs.flutter.dev/)
- [AWS Amplify Documentation](https://docs.amplify.aws/)
- [Dart Language Guide](https://dart.dev/guides)

### Setup Guides
- [Flutter Installation](https://docs.flutter.dev/get-started/install)
- [AWS Amplify Setup](https://docs.amplify.aws/lib/project-setup/prereq/q/platform/flutter/)
- [Flutter for Windows](https://docs.flutter.dev/get-started/install/windows)
- [Flutter for Linux](https://docs.flutter.dev/get-started/install/linux)

## ✅ Verification Checklist

Before starting development, verify:

- [ ] Flutter SDK installed (`flutter doctor`)
- [ ] Dart SDK working (`dart --version`)
- [ ] Platform-specific tools installed (Android Studio/Xcode)
- [ ] AWS account created and configured
- [ ] AWS Amplify CLI installed and configured
- [ ] Flutter packages installed (`flutter pub get`)
- [ ] Emulator/Simulator set up and running
- [ ] Git configured

## 🐛 Troubleshooting

### Common Issues

1. **Flutter Doctor Issues**
   ```bash
   flutter doctor -v
   ```
   Follow the suggestions to fix missing components.

2. **Android License Issues**
   ```bash
   flutter doctor --android-licenses
   ```

3. **Pod Installation Issues (iOS)**
   ```bash
   cd ios
   pod install
   ```

4. **AWS Amplify Issues**
   ```bash
   amplify status
   amplify pull
   ```

---

**Last Updated**: December 2024

