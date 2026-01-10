# Network Debug Çözümleri

## Hata Açıklaması
```
SocketException: Failed host lookup: 'cognito-idp.eu-central-1.amazonaws.com' (OS Error: No address associated with hostname, errno = 7)
```

## Çözüm 1: Android Emülatör Cold Boot
1. Android Studio > AVD Manager
2. Emülatörü kapatın
3. "Cold Boot Now" ile başlatın
4. Emülatörde Chrome açıp internet testi yapın (google.com)

## Çözüm 2: DNS Değiştirme (Emülatör)
Emülatörü komut satırından DNS ayarıyla başlatın:
```bash
emulator -avd <AVD_NAME> -dns-server 8.8.8.8,8.8.4.4
```

## Çözüm 3: Android Manifest Permissions
`android/app/src/main/AndroidManifest.xml` dosyasına ekleyin:
```xml
<uses-permission android:name="android.permission.INTERNET"/>
<uses-permission android:name="android.permission.ACCESS_NETWORK_STATE"/>
```

## Çözüm 4: Network Security Configuration
Android 9+ için cleartext traffic izni gerekebilir.

## Çözüm 5: Proxy Ayarları
Eğer kurumsal ağ kullanıyorsanız, proxy ayarlarını emülatöre ekleyin.

## Test Komutu
Uygulamayı verbose modda çalıştırın:
```bash
flutter run -d emulator-5554 --verbose
```
