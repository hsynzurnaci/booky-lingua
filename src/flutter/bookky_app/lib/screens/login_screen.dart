import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  final Function(bool) onLoginStatusChanged;

  const LoginScreen({super.key, required this.onLoginStatusChanged});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isLogin = true; // Toggle between login and register
  bool _isLoading = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _submitForm() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });
      final auth = AuthService();
      final email = _emailController.text.trim();
      final password = _passwordController.text;
      final username = email; // using email as username

      try {
        if (_isLogin) {
          final res = await auth.girisYap(username: username, password: password);
          if (res.startsWith('SUCCESS')) {
            widget.onLoginStatusChanged(true);
          } else if (res.startsWith('ERROR_CONFIRM')) {
            await _showConfirmationDialog(username);
          } else {
            if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(res)));
          }
        } else {
          final res = await auth.kayitOl(username: username, email: email, password: password);
          if (res.startsWith('SUCCESS') || res.startsWith('SUCCESS_CONFIRM')) {
            await _showConfirmationDialog(username);
          } else {
            if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(res)));
          }
        }
      } finally {
        if (mounted) setState(() { _isLoading = false; });
      }
    }
  }

  Future<void> _showConfirmationDialog(String username) async {
    final codeController = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Onay Kodu'),
        content: TextField(
          controller: codeController,
          decoration: const InputDecoration(labelText: 'E-posta onay kodu'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('İptal')),
          ElevatedButton(onPressed: () => Navigator.of(context).pop(true), child: const Text('Onayla')),
        ],
      ),
    );

    if (confirmed == true) {
      final code = codeController.text.trim();
      final auth = AuthService();
      final res = await auth.onayKoduGir(username: username, confirmationCode: code);
      if (res.startsWith('SUCCESS')) {
        if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Hesap onaylandı. Giriş yapılıyor...')));
        final email = _emailController.text.trim();
        final password = _passwordController.text;
        final signInRes = await auth.girisYap(username: email, password: password);
        if (signInRes.startsWith('SUCCESS')) {
          widget.onLoginStatusChanged(true);
        } else {
          if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(signInRes)));
        }
      } else {
        if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(res)));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isLogin ? 'Giriş Yap' : 'Kayıt Ol'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.account_circle,
                size: 100,
                color: Colors.deepPurple[300],
              ),
              const SizedBox(height: 32),
              // Kullanıcı adı alanı (register ve login için)
              if (!_isLogin || _isLogin) ...[
                TextFormField(
                  controller: _usernameController,
                  decoration: const InputDecoration(
                    labelText: 'Kullanıcı Adı',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Lütfen kullanıcı adınızı girin';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
              ],
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'E-posta',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Lütfen e-posta adresinizi girin';
                  }
                  if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                    return 'Geçerli bir e-posta adresi girin';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Şifre',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lock),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Lütfen şifrenizi girin';
                  }
                  if (value.length < 8) {
                    return 'Şifre en az 8 karakter olmalıdır';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              // Kayıt sırasında şifre doğrulama alanı
              if (!_isLogin) ...[
                TextFormField(
                  controller: _confirmPasswordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Şifre (Tekrar)',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.lock),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Lütfen şifrenizi tekrar girin';
                    }
                    if (value != _passwordController.text) {
                      return 'Şifreler eşleşmiyor';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
              ],
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _submitForm,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(16),
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                  ),
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : Text(
                          _isLogin ? 'Giriş Yap' : 'Kayıt Ol',
                          style: const TextStyle(fontSize: 16),
                        ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      setState(() {
                        _isLogin = !_isLogin;
                      });
                    },
                    child: Text(
                      _isLogin ? 'Hesabınız yok mu? Kayıt Ol' : 'Zaten hesabınız var mı? Giriş Yap',
                      style: TextStyle(color: Colors.deepPurple[300]),
                    ),
                  ),
                  Row(
                    children: [
                      TextButton(
                        onPressed: _showForgotUsernameDialog,
                        child: const Text('Kullanıcı adımı unuttum', style: TextStyle(fontSize: 12)),
                      ),
                      const SizedBox(width: 8),
                      TextButton(
                        onPressed: _showForgotPasswordDialog,
                        child: const Text('Şifremi unuttum', style: TextStyle(fontSize: 12)),
                      ),
                    ],
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --------------------------------------------------
  // Unuttum: Kullanıcı adı (küçük dialog)
  // --------------------------------------------------
  void _showForgotUsernameDialog() async {
    final emailController = TextEditingController();
    final res = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Kullanıcı Adımı Unuttum'),
        content: TextField(
          controller: emailController,
          decoration: const InputDecoration(labelText: 'Kayıtlı e-posta adresi'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('İptal')),
          ElevatedButton(onPressed: () => Navigator.of(context).pop(true), child: const Text('Gönder')),
        ],
      ),
    );

    if (res == true) {
      // Basit yol: Cognito'da kullanıcı adını e-posta'dan çekmek doğrudan mümkün olmayabilir.
      // Burada sadece bilgi veriyoruz; ileri bir adım istersen bu iş için backend/yardım linki ekleriz.
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Kayıtlı e-postanıza kullanıcı adı bilgisi gönderilemez. Lütfen destek ile iletişime geçin.')));
    }
  }

  // --------------------------------------------------
  // Unuttum: Şifre (başlatma -> kod gönderme ve onayla)
  // --------------------------------------------------
  void _showForgotPasswordDialog() async {
    final usernameController = TextEditingController();
    final start = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Şifremi Unuttum'),
        content: TextField(
          controller: usernameController,
          decoration: const InputDecoration(labelText: 'Kullanıcı Adı'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('İptal')),
          ElevatedButton(onPressed: () => Navigator.of(context).pop(true), child: const Text('Gönder')),
        ],
      ),
    );

    if (start == true) {
      final auth = AuthService();
      final username = usernameController.text.trim();
      final res = await auth.resetPassword(username: username);
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(res)));
      if (res.startsWith('SUCCESS_CODE_SENT')) {
        // Kodu alıp yeni şifre belirleme
        await _showConfirmResetDialog(username);
      }
    }
  }

  Future<void> _showConfirmResetDialog(String username) async {
    final codeController = TextEditingController();
    final newPassController = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Şifre Sıfırlama'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: codeController, decoration: const InputDecoration(labelText: 'Onay Kodu')),
            TextField(controller: newPassController, decoration: const InputDecoration(labelText: 'Yeni Şifre'), obscureText: true),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('İptal')),
          ElevatedButton(onPressed: () => Navigator.of(context).pop(true), child: const Text('Onayla')),
        ],
      ),
    );

    if (confirmed == true) {
      final auth = AuthService();
      final code = codeController.text.trim();
      final newPassword = newPassController.text;
      final res = await auth.confirmResetPassword(username: username, newPassword: newPassword, confirmationCode: code);
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(res)));
    }
  }
}