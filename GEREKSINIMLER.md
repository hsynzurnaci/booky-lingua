# Booky Lingua - Gereksinimler Listesi

Bu doküman, Booky Lingua projesini çalıştırmak için gereken tüm yazılım, araçlar ve bağımlılıkları içermektedir.

## Sistem Gereksinimleri

### İşletim Sistemi
- **Windows**: Windows 10 veya üzeri
- **macOS**: macOS 10.14 veya üzeri
- **Linux**: Ubuntu 18.04 veya üzeri (veya eşdeğer dağıtımlar)

### Donanım
- En az 8 GB RAM (16 GB önerilir)
- En az 10 GB boş disk alanı
- İnternet bağlantısı (AWS Amplify servisleri için)

## Yazılım Gereksinimleri

### 1. Flutter SDK
- **Versiyon**: Flutter 3.8.1 veya üzeri
- **Kurulum**: 
  ```bash
  # Flutter'ı indirin: https://flutter.dev/docs/get-started/install
  flutter doctor -v
  ```

### 2. Dart SDK
- Flutter SDK ile birlikte gelir
- **Versiyon**: Dart 3.8.1 veya üzeri (Flutter SDK ile uyumlu)

### 3. Android Studio (Android geliştirme için)
- **Versiyon**: Arctic Fox veya üzeri
- Android SDK (API Level 21 veya üzeri)
- Android SDK Command-line Tools
- Android SDK Build-Tools
- Android Emulator (opsiyonel, cihaz testi için)

### 4. Xcode (iOS geliştirme için - yalnızca macOS)
- **Versiyon**: Xcode 14.0 veya üzeri
- CocoaPods (iOS bağımlılıkları için)
  ```bash
  sudo gem install cocoapods
  ```

### 5. Git
- **Versiyon**: Git 2.0 veya üzeri
- **Kurulum**: https://git-scm.com/downloads

### 6. AWS Amplify CLI (opsiyonel - backend yönetimi için)
- **Kurulum**:
  ```bash
  npm install -g @aws-amplify/cli
  amplify configure
  ```

## Flutter Bağımlılıkları

Tüm bağımlılıklar `src/flutter/bookky_app/pubspec.yaml` dosyasında tanımlanmıştır.

### Ana Bağımlılıklar

#### UI ve Navigasyon
- **flutter**: SDK
- **cupertino_icons**: ^1.0.8 - iOS tarzı ikonlar
- **curved_navigation_bar**: ^1.0.3 - Eğrisel alt navigasyon çubuğu

#### Dosya ve Ağ İşlemleri
- **file_picker**: ^8.0.3 - Dosya seçici widget
- **http**: ^1.2.2 - HTTP istekleri için

#### AWS Amplify Entegrasyonu
- **amplify_flutter**: ^2.6.0 - AWS Amplify Flutter SDK
- **amplify_auth_cognito**: ^2.6.0 - AWS Cognito kimlik doğrulama
- **amplify_storage_s3**: ^2.6.0 - AWS S3 depolama servisi

### Geliştirme Bağımlılıkları

- **flutter_test**: Flutter test framework'ü
- **flutter_lints**: ^6.0.0 - Dart kod analizi kuralları
- **build_runner**: ^2.4.11 - Kod üretimi araçları

## Bağımlılıkların Kurulumu

Proje kök dizininde aşağıdaki komutu çalıştırın:

```bash
cd src/flutter/bookky_app
flutter pub get
```

## AWS Amplify Yapılandırması

### 1. AWS Hesabı Oluşturma
- AWS hesabınızın olması gerekir (https://aws.amazon.com)

### 2. Amplify CLI Kurulumu ve Yapılandırma
```bash
npm install -g @aws-amplify/cli
amplify configure
```

### 3. Amplify Projesini Başlatma
```bash
cd src/flutter/bookky_app
amplify init
```

### 4. Gerekli Servisleri Ekleme
- **Authentication (Cognito)**: `amplify add auth`
- **Storage (S3)**: `amplify add storage`

### 5. Yapılandırmayı Deploy Etme
```bash
amplify push
```

**Not**: `amplifyconfiguration.dart` dosyası otomatik olarak oluşturulur ve `.gitignore` içinde yer alır. Her geliştirici kendi AWS yapılandırmasını oluşturmalıdır.

## Platforma Özel Gereksinimler

### Android
- Java Development Kit (JDK) 11 veya üzeri
- Android Studio ile Android SDK kurulumu
- `local.properties` dosyası (Android Studio tarafından otomatik oluşturulur)

### iOS (yalnızca macOS)
- Xcode
- CocoaPods
- iOS Simulator veya fiziksel iOS cihaz

### Web
- Chrome, Firefox veya Safari (test için)

## Kurulum Adımları

1. **Flutter SDK'yı kurun**
   ```bash
   flutter doctor
   ```
   Tüm eksiklikleri giderin.

2. **Projeyi klonlayın**
   ```bash
   git clone <repository-url>
   cd booky-lingua-master
   ```

3. **Bağımlılıkları yükleyin**
   ```bash
   cd src/flutter/bookky_app
   flutter pub get
   ```

4. **AWS Amplify yapılandırmasını oluşturun** (yukarıdaki adımları takip edin)

5. **Projeyi çalıştırın**
   ```bash
   flutter run
   ```

## Sorun Giderme

### Flutter Doctor Komutu
Proje kurulumunda sorun yaşarsanız:
```bash
flutter doctor -v
```

### Bağımlılık Sorunları
```bash
flutter clean
flutter pub get
```

### Android Build Sorunları
```bash
cd android
./gradlew clean
```

### iOS Build Sorunları
```bash
cd ios
pod deintegrate
pod install
```

## Versiyon Kontrolü

- **Flutter**: 3.8.1+
- **Dart**: 3.8.1+
- **Amplify Flutter**: 2.6.0
- **Android**: API Level 21+
- **iOS**: 12.0+

## Ek Kaynaklar

- [Flutter Dokümantasyonu](https://flutter.dev/docs)
- [AWS Amplify Flutter Dokümantasyonu](https://docs.amplify.aws/lib/q/platform/flutter/)
- [Dart Dokümantasyonu](https://dart.dev/guides)

## Destek

Sorun yaşarsanız veya ek bilgiye ihtiyacınız varsa, proje issue'larını kontrol edin veya yeni bir issue oluşturun.
