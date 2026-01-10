import 'package:flutter/material.dart';
import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';

import 'amplifyconfiguration.dart';
import 'screens/home_page.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bookky',

      // TEMA AYARLARI (KOYU TEMA MODUNDA SABİTLENDİ)
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light, 
        ),
        useMaterial3: true,
        brightness: Brightness.light,
      ),

      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark, 
        ),
        useMaterial3: true,
        brightness: Brightness.dark,
      ),

      themeMode: ThemeMode.dark,

      home: const MyAppHome(), // Authentication wrapper
    );
  }
}

class MyAppHome extends StatefulWidget {
  const MyAppHome({super.key});

  @override
  State<MyAppHome> createState() => _MyAppHomeState();
}

class _MyAppHomeState extends State<MyAppHome> {
  bool _isLoggedIn = false;
  bool _amplifyConfigured = false;

  void _handleLoginStatusChange(bool isLoggedIn) {
    setState(() {
      _isLoggedIn = isLoggedIn;
    });
  }

  void _handleLogout() async {
    // Amplify'dan çıkış yap
    try {
      await Amplify.Auth.signOut();
      safePrint('Çıkış yapıldı');
    } catch (e) {
      safePrint('Çıkış hatası: $e');
    }
    
    setState(() {
      _isLoggedIn = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!_amplifyConfigured) {
      return const MaterialApp(
        home: Scaffold(body: Center(child: CircularProgressIndicator())),
      );
    }
    if (_isLoggedIn) {
      return HomePage(onLogout: _handleLogout);
    } else {
      return LoginScreen(onLoginStatusChanged: _handleLoginStatusChange);
    }
  }

  @override
  void initState() {
    super.initState();
    _configureAmplify();
  }

  Future<void> _configureAmplify() async {
    try {
      if (!_amplifyConfigured) {
        await Amplify.addPlugin(AmplifyAuthCognito());
        await Amplify.configure(amplifyconfig);
        setState(() => _amplifyConfigured = true);
        
        // Amplify yapılandırıldıktan sonra mevcut oturum kontrolü yap
        await _checkCurrentSession();
      }
    } catch (e) {
      safePrint('Amplify configure error: $e');
      setState(() => _amplifyConfigured = true);
    }
  }

  Future<void> _checkCurrentSession() async {
    try {
      final user = await Amplify.Auth.getCurrentUser();
      if (user.userId.isNotEmpty) {
        setState(() => _isLoggedIn = true);
        safePrint('Mevcut oturum bulundu: ${user.username}');
      }
    } catch (e) {
      safePrint('Oturum kontrolü: Kullanıcı giriş yapmamış');
    }
  }
}