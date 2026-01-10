  import 'package:flutter/material.dart';
import 'leaderboard_page.dart';

class LigPage extends StatelessWidget {
  const LigPage({super.key});

  @override
  Widget build(BuildContext context) {
    // KENDİ APPBAR'I OLAN SCAFFOLD
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liderlik Tabloları'),
        backgroundColor: Colors.green,
        actions: const [
          Icon(Icons.star),
          SizedBox(width: 10),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Liderlik Tabloları', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LeaderboardPage()),
                );
              },
              icon: const Icon(Icons.leaderboard),
              label: const Text('Detaylı Liderlik Tablosu'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
                minimumSize: const Size(200, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}