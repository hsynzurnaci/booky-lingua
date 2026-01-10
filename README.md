# Booky Lingua 🌍📚

Booky Lingua, dil öğrenmeyi eğlenceli ve etkileşimli hale getiren kapsamlı bir Flutter uygulamasıdır. AWS Amplify ile güçlendirilmiş bu uygulama, kullanıcılarına okuma, dinleme, konuşma ve çeviri gibi çeşitli dil öğrenme özellikleri sunar.

## ✨ Özellikler

- 🔐 **Kimlik Doğrulama**: AWS Cognito ile güvenli kullanıcı girişi
- 📖 **Okuma ve Dinleme**: İnteraktif metin okuma ve dinleme alıştırmaları
- 🗣️ **Konuşma Pratiği**: AI destekli konuşma asistanı ile telaffuz geliştirme
- 🌐 **Çeviri**: Anlık metin çevirisi özelliği
- 📰 **Haber Okuma**: Güncel haberlerle dil öğrenme
- 📚 **Sözlük**: Kelime öğrenme ve saklama
- 🎮 **Gamification**: Oyunlaştırma ile motivasyon
- 📊 **Liderlik Tablosu**: Diğer kullanıcılarla rekabet
- 🎵 **Müzik Entegrasyonu**: Müzik ile dil öğrenme
- 📈 **İstatistikler**: İlerleme takibi ve analiz

## 🏗️ Proje Yapısı

```
booky-lingua-master/
├── src/
│   └── flutter/
│       └── bookky_app/          # Ana Flutter uygulaması
│           ├── lib/
│           │   ├── main.dart
│           │   ├── screens/     # Ekranlar
│           │   ├── services/    # Servisler (Auth, News)
│           │   └── widgets/     # Özel widget'lar
│           ├── android/         # Android platform dosyaları
│           ├── ios/             # iOS platform dosyaları
│           ├── web/             # Web platform dosyaları
│           └── pubspec.yaml     # Bağımlılıklar
├── amplify_backup_*/            # AWS Amplify yedekleri
├── GEREKSINIMLER.md            # Detaylı gereksinim listesi
└── README.md                    # Bu dosya
```

## 🚀 Hızlı Başlangıç

### Ön Gereksinimler

1. **Flutter SDK** (3.8.1 veya üzeri)
2. **Dart SDK** (Flutter ile birlikte gelir)
3. **Android Studio** (Android geliştirme için)
4. **Xcode** (iOS geliştirme için - yalnızca macOS)
5. **AWS Hesabı** (Amplify servisleri için)

Detaylı gereksinim listesi için [GEREKSINIMLER.md](GEREKSINIMLER.md) dosyasına bakın.

### Kurulum

1. **Projeyi klonlayın**
   ```bash
   git clone <repository-url>
   cd booky-lingua-master
   ```

2. **Bağımlılıkları yükleyin**
   ```bash
   cd src/flutter/bookky_app
   flutter pub get
   ```

3. **AWS Amplify yapılandırmasını oluşturun**
   ```bash
   npm install -g @aws-amplify/cli
   amplify configure
   amplify init
   amplify add auth
   amplify add storage
   amplify push
   ```

4. **Uygulamayı çalıştırın**
   ```bash
   flutter run
   ```

## 🛠️ Teknolojiler

- **Flutter**: Cross-platform UI framework
- **Dart**: Programlama dili
- **AWS Amplify**: Backend servisleri
  - **Amazon Cognito**: Kimlik doğrulama
  - **Amazon S3**: Dosya depolama
- **Material Design 3**: Modern UI tasarımı

## 📱 Desteklenen Platformlar

- ✅ Android
- ✅ iOS
- ✅ Web
- ✅ Windows (deneysel)
- ✅ macOS (deneysel)
- ✅ Linux (deneysel)

## 📝 Geliştirme

### Kod Yapısı

- **screens/**: Tüm uygulama ekranları
- **services/**: API ve authentication servisleri
- **widgets/**: Yeniden kullanılabilir UI bileşenleri

### Çalıştırma

```bash
# Android
flutter run -d android

# iOS
flutter run -d ios

# Web
flutter run -d chrome

# Belirli bir cihaz için
flutter devices  # Mevcut cihazları listele
flutter run -d <device-id>
```

### Build

```bash
# Android APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release

# iOS
flutter build ios --release

# Web
flutter build web --release
```

## 🔒 Güvenlik

- AWS Cognito ile güvenli kimlik doğrulama
- Amplify configuration dosyaları `.gitignore` içinde (her geliştirici kendi yapılandırmasını oluşturmalı)
- Hassas bilgiler için environment variables kullanımı

## 🤝 Katkıda Bulunma

1. Bu repository'yi fork edin
2. Yeni bir branch oluşturun (`git checkout -b feature/AmazingFeature`)
3. Değişikliklerinizi commit edin (`git commit -m 'Add some AmazingFeature'`)
4. Branch'inizi push edin (`git push origin feature/AmazingFeature`)
5. Bir Pull Request oluşturun

## 📄 Lisans

Bu proje özel bir lisans altındadır.

## 📧 İletişim

Sorularınız veya önerileriniz için lütfen bir issue oluşturun.

## 🙏 Teşekkürler

- Flutter ekibine harika framework için
- AWS Amplify ekibine backend servisleri için
- Tüm açık kaynak kütüphane geliştiricilerine

---

**Not**: Bu uygulama AWS Amplify servislerini kullanır. Üretim ortamında kullanmadan önce AWS maliyetlerini kontrol etmeyi unutmayın.
