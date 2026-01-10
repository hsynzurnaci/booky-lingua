import 'package:flutter/material.dart';
import '../screens/reading_listening_page.dart';
import '../screens/translation_page.dart';
import '../screens/speaking_bot_page.dart';
import '../screens/music_integration_page.dart';
import '../screens/leaderboard_page.dart';
import '../screens/mucadele_page.dart';
import '../screens/profile_page.dart';
import '../screens/news_reading_page.dart';
import 'feature_card_widget.dart';



class MainContentPage extends StatefulWidget {
  const MainContentPage({super.key});

  @override
  State<MainContentPage> createState() => _MainContentPageState();
}

class _MainContentPageState extends State<MainContentPage> {
  int _subSelectedIndex = 0;

  Widget _buildMainContent() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          const Text(
            'Öğrenme Araçları',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                FeatureCardWidget(
                  title: 'Okuma ve Dinleme',
                  description: 'Kitap okurken dinleme',
                  icon: Icons.menu_book,
                  iconColor: Colors.deepPurple,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ReadingListeningPage(),
                      ),
                    );
                  },
                ),
                FeatureCardWidget(
                  title: 'AI Çeviri',
                  description: 'Kelime ve cümle çevirisi',
                  icon: Icons.translate,
                  iconColor: Colors.blue,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TranslationPage(),
                      ),
                    );
                  },
                ),
                FeatureCardWidget(
                  title: 'Speaking Bot',
                  description: 'AI konuşma pratiği',
                  icon: Icons.mic,
                  iconColor: Colors.green,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SpeakingBotPage(),
                      ),
                    );
                  },
                ),
                FeatureCardWidget(
                  title: 'Müzik',
                  description: 'Şarkı sözü analizi',
                  icon: Icons.music_note,
                  iconColor: Colors.pink,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MusicIntegrationPage(),
                      ),
                    );
                  },
                ),
                FeatureCardWidget(
                  title: 'News Reading',
                  description: 'Read news at different levels',
                  icon: Icons.article,
                  iconColor: Colors.teal,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const NewsReadingPage(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  final List<String> _buttonLabels = const [
    'Ana Sayfa',
    'İstatistikler',
    'Ayarlar',
    'Hakkında',
  ];

  @override
  Widget build(BuildContext context) {
    // KENDİ APPBAR'I OLAN SCAFFOLD
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bookky Anasayfa'),
        backgroundColor: Theme.of(context).primaryColor, 
      ),
      body: Column(
        children: [
          // BUTONLAR: Yatay ScrollView içinde butonları listeliyoruz
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
            child: SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _buttonLabels.length,
                itemBuilder: (context, index) {
                  final bool isSelected = index == _subSelectedIndex;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _subSelectedIndex = index;
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isSelected 
                            ? Theme.of(context).colorScheme.secondary 
                            : Theme.of(context).cardColor,
                        foregroundColor: isSelected 
                            ? Theme.of(context).colorScheme.onSecondary 
                            : Theme.of(context).colorScheme.onSurface,
                      ),
                      child: Text(_buttonLabels[index]),
                    ),
                  );
                },
              ),
            ),
          ),
          
          // İÇERİK: Seçili alt sayfanın içeriği
          Expanded(
            child: _subSelectedIndex == 0 ? _buildMainContent() : const Center(
              child: Text('Bu bölüm geliştirme aşamasındadır'),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const LeaderboardPage()),
          );
        },
        child: const Icon(Icons.leaderboard),
      ),
    );
  }
}