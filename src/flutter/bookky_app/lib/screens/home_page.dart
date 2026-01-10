import 'package:flutter/material.dart';
import 'sozluk_page.dart';
import 'lig_page.dart';
import 'mucadele_page.dart';
import 'profile_page.dart';
import '../widgets/main_content_page.dart';

// Define a callback type for logout
typedef LogoutCallback = void Function();

class HomePage extends StatefulWidget {
  final LogoutCallback onLogout;

  const HomePage({super.key, required this.onLogout});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  void _onNavBarItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // İkon boyutlarını sabit değişkenler
  static const double _selectedIconSize = 30.0;
  static const double _unselectedIconSize = 24.0;

  // BottomNavigationBarItem'ı dinamik olarak oluşturan yardımcı metot
  BottomNavigationBarItem _buildNavItem(
    int index, 
    IconData iconData, 
    String label,
  ) {
    final isSelected = index == _selectedIndex;
    final size = isSelected ? _selectedIconSize : _unselectedIconSize;

    return BottomNavigationBarItem(
      // İKON BÜYÜTME
      icon: Icon(iconData, size: size),
      label: label,
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentBrightness = Theme.of(context).brightness;
    
    return Scaffold(
      // AppBar KALDIRILDI. Her sayfa kendi AppBar'ını body içinde tanımlar.
      
      body: _getPage(_selectedIndex), // Seçili sayfa içeriğini gösterir
      
      // BottomNavigationBar: Ortak, sabit ve yükseltilmiş yapı.
      bottomNavigationBar: Card(
        elevation: 10.0, 
        margin: EdgeInsets.zero,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(0.0), 
            topRight: Radius.circular(0.0),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onNavBarItemTapped,
          
          // Yazı Büyütme ve Kalınlaştırma
          selectedLabelStyle: const TextStyle(
            fontSize: 14.0, 
            fontWeight: FontWeight.bold,
          ),
          unselectedLabelStyle: const TextStyle(
            fontSize: 12.0,
          ),
          
          // Tema duyarlı renkler
          selectedItemColor: currentBrightness == Brightness.dark
            ? Colors.blue[300]
            : Colors.blue[800],
          unselectedItemColor: Colors.grey[600], 
          elevation: 0.0, 

          // Navigasyon Öğeleri
          items: [
            _buildNavItem(0, Icons.home, 'Ana Sayfa'),
            _buildNavItem(1, Icons.book, 'Sözlük'),
            _buildNavItem(2, Icons.leaderboard, 'Lig'),
            _buildNavItem(3, Icons.flag, 'Mücadele'),
            _buildNavItem(4, Icons.person, 'Profil'),
          ],
        ),
      ),
    );
  }

  // Sayfaları döndüren metot
  Widget _getPage(int index) {
    switch (index) {
      case 0:
        return const MainContentPage(); // Ana Sayfa İçeriği (İç Navigasyonlu)
      case 1:
        return const SozlukPage();
      case 2:
        return const LigPage();
      case 3:
        return const MucadelePage();
      case 4:
        return ProfilePage(onLogout: widget.onLogout);
      default:
        return const MainContentPage(); 
    }
  }
}