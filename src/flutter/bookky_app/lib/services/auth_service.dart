import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'package:amplify_flutter/amplify_flutter.dart';

// Bu servis, Kayıt Olma, Giriş Yapma ve Hata Yönetimi gibi
// tüm Cognito işlemlerini yürütecektir.
class AuthService {
  // -------------------------------------------------------------------
  // 1. KAYIT OL (SIGN UP) FONKSİYONU
  // -------------------------------------------------------------------
  Future<String> kayitOl({
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      final result = await Amplify.Auth.signUp(
        username: username,
        password: password,
        options: SignUpOptions(
          userAttributes: {
            // E-posta adresini zorunlu bir özellik olarak ekliyoruz
            CognitoUserAttributeKey.email: email,
          },
        ),
      );

      // Kayıt başarılı olduysa, Cognito e-posta onayı bekler.
      if (result.isSignUpComplete) {
        return 'SUCCESS: Kayıt Başarılı. Giriş yapabilirsiniz.';
      } else {
        // Genellikle buraya düşer, çünkü varsayılan olarak e-posta onayı gerekir
        return 'SUCCESS_CONFIRM: Kayıt başarılı. E-posta adresinize gelen onay kodunu girin.';
      }

    } on UsernameExistsException {
      // Cognito, kullanıcı adı veya e-posta zaten kayıtlıysa bu hatayı verir.
      return 'ERROR: Bu kullanıcı adı zaten kayıtlı. Lütfen başka bir kullanıcı adı deneyin.';
    } on InvalidPasswordException {
      // Amplify CLI'da ayarladığımız şifre kurallarına uyulmazsa
      return 'ERROR: Şifreniz çok zayıf. En az 8 karakter, büyük/küçük harf ve rakam içermelidir.';
    } on NetworkException catch (e) {
      safePrint('Network Hatası: $e');
      return 'ERROR: Kayıt sırasında bilinmeyen bir hata oluştu:\nNetworkException: ${e.message}\n"recoverySuggestion": "${e.recoverySuggestion}",\n"underlyingException": "${e.underlyingException}"';
    } on AmplifyException catch (e) {
      safePrint('Kayıt Hata Detayı: $e');
      return 'ERROR: Kayıt sırasında bilinmeyen bir hata oluştu: ${e.message ?? e.toString()}';
    } catch (e) {
      safePrint('Kayıt Hata Detayı (unknown): $e');
      return 'ERROR: Kayıt sırasında bilinmeyen bir hata oluştu: ${e.toString()}';
    }
  }

  // -------------------------------------------------------------------
  // 2. ONAY KODU GİR (CONFIRM SIGN UP)
  // -------------------------------------------------------------------
  Future<String> onayKoduGir({
    required String username,
    required String confirmationCode,
  }) async {
    try {
      final result = await Amplify.Auth.confirmSignUp(
        username: username,
        confirmationCode: confirmationCode,
      );
      if (result.isSignUpComplete) {
        return 'SUCCESS: Hesabınız başarıyla onaylandı. Giriş yapabilirsiniz.';
      }
      return 'ERROR: Onay işlemi tamamlanamadı.';
    } on CodeMismatchException {
      return 'ERROR: Girdiğiniz onay kodu yanlış.';
    } on AmplifyException catch (e) {
      return 'ERROR: Onay kodu hatası: ${e.toString()}';
    } catch (e) {
      return 'ERROR: Onay kodu hatası.';
    }
  }

  // -------------------------------------------------------------------
  // 3. GİRİŞ YAP (SIGN IN) FONKSİYONU
  // -------------------------------------------------------------------
  Future<String> girisYap({
    required String username,
    required String password,
  }) async {
    try {
      // Önce mevcut oturum var mı kontrol et
      try {
        final currentUser = await Amplify.Auth.getCurrentUser();
        if (currentUser.userId.isNotEmpty) {
          // Zaten giriş yapılmış
          return 'SUCCESS: Zaten giriş yapılmış.';
        }
      } catch (_) {
        // Kullanıcı yok, devam et
      }

      final result = await Amplify.Auth.signIn(
        username: username,
        password: password,
      );

      if (result.isSignedIn) {
        return 'SUCCESS: Başarıyla giriş yapıldı.';
      } else {
        return 'ERROR: Giriş işlemi tamamlanamadı. Ek doğrulama gerekebilir.';
      }

    } on AmplifyException catch (e) {
      // Cognito'nun yaygın giriş hataları
      final msg = e.message ?? '';
      if (msg.contains('UserNotFoundException')) {
        return 'ERROR: Kullanıcı bulunamadı. Lütfen kullanıcı adınızı kontrol edin.';
      } else if (msg.contains('NotAuthorizedException')) {
        return 'ERROR: Kullanıcı adı veya şifre yanlış.';
      } else if (msg.contains('UserNotConfirmedException')) {
        return 'ERROR_CONFIRM: Lütfen önce e-posta adresinize gelen onay kodunu girin.';
      }

      safePrint('Giriş Hata Detayı: $e');
      return 'ERROR: Giriş sırasında bir hata oluştu: ${e.message ?? e.toString()}';
    } catch (e) {
      safePrint('Giriş Hata Detayı (unknown): $e');
      return 'ERROR: Giriş sırasında bir hata oluştu.';
    }
  }

  // -------------------------------------------------------------------
  // 4. OTURUM DURUMU KONTROLÜ
  // -------------------------------------------------------------------
  Future<bool> oturumKontrol() async {
    try {
      final user = await Amplify.Auth.getCurrentUser();
      return user != null;
    } on AmplifyException catch (_) {
      return false;
    } catch (_) {
      return false;
    }
  }

  // -------------------------------------------------------------------
  // 5. ŞİFRE SIFIRLAMA (RESET PASSWORD) - Başlatma (kod gönderme)
  // -------------------------------------------------------------------
  Future<String> resetPassword({required String username}) async {
    try {
      final ResetPasswordResult result = await Amplify.Auth.resetPassword(username: username);
      if (result.isPasswordReset) {
        return 'SUCCESS: Şifre sıfırlandı.';
      } else {
        return 'SUCCESS_CODE_SENT: Onay kodu gönderildi.';
      }
    } on AmplifyException catch (e) {
      safePrint('ResetPassword Hata: $e');
      return 'ERROR: Şifre sıfırlama sırasında hata: ${e.message ?? e.toString()}';
    } catch (e) {
      safePrint('ResetPassword Hata (unknown): $e');
      return 'ERROR: Şifre sıfırlama sırasında bilinmeyen bir hata oluştu.';
    }
  }

  // -------------------------------------------------------------------
  // 6. ŞİFRE SIFIRLAMA - Onay kodu ile yeni şifre belirleme
  // -------------------------------------------------------------------
  Future<String> confirmResetPassword({
    required String username,
    required String newPassword,
    required String confirmationCode,
  }) async {
    try {
      await Amplify.Auth.confirmResetPassword(
        username: username,
        newPassword: newPassword,
        confirmationCode: confirmationCode,
      );
      return 'SUCCESS: Şifre başarıyla sıfırlandı.';
    } on AmplifyException catch (e) {
      safePrint('ConfirmResetPassword Hata: $e');
      return 'ERROR: Şifre sıfırlama onayı sırasında hata: ${e.message ?? e.toString()}';
    } catch (e) {
      safePrint('ConfirmResetPassword Hata (unknown): $e');
      return 'ERROR: Şifre sıfırlama onayı sırasında bilinmeyen bir hata oluştu.';
    }
  }

  // -------------------------------------------------------------------
  // 7. ÇIKIŞ YAP (SIGN OUT)
  // -------------------------------------------------------------------
  Future<String> cikisYap() async {
    try {
      await Amplify.Auth.signOut();
      return 'SUCCESS: Başarıyla çıkış yapıldı.';
    } on AmplifyException catch (e) {
      safePrint('SignOut Hata: $e');
      return 'ERROR: Çıkış sırasında hata: ${e.message ?? e.toString()}';
    } catch (e) {
      safePrint('SignOut Hata (unknown): $e');
      return 'ERROR: Çıkış sırasında bilinmeyen bir hata oluştu.';
    }
  }
}
