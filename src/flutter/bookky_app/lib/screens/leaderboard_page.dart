import 'package:flutter/material.dart';

class LeaderboardPage extends StatefulWidget {
  const LeaderboardPage({super.key});

  @override
  State<LeaderboardPage> createState() => _LeaderboardPageState();
}

class _LeaderboardPageState extends State<LeaderboardPage> {
  List<Map<String, dynamic>> _leaderboard = [
    {'name': 'Ali Yılmaz', 'points': 2450, 'rank': 1},
    {'name': 'Ayşe Demir', 'points': 2100, 'rank': 2},
    {'name': 'Mehmet Kaya', 'points': 1950, 'rank': 3},
    {'name': 'Elif Şahin', 'points': 1800, 'rank': 4},
    {'name': 'Fatma Özkan', 'points': 1650, 'rank': 5},
    {'name': 'Ahmet Yıldız', 'points': 1500, 'rank': 6},
    {'name': 'Zeynep Korkmaz', 'points': 1450, 'rank': 7},
    {'name': 'Mustafa Aydın', 'points': 1300, 'rank': 8},
    {'name': 'İrem Çelik', 'points': 1250, 'rank': 9},
    {'name': 'Sen', 'points': 1250, 'rank': 10, 'isCurrentUser': true},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liderlik Tablosu'),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'En İyi 10 Kullanıcı',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            
            const SizedBox(height: 16),
            
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _leaderboard.length,
              itemBuilder: (context, index) {
                var user = _leaderboard[index];
                bool isCurrentUser = user['isCurrentUser'] ?? false;
                
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isCurrentUser ? Colors.blue[100] : Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isCurrentUser ? Colors.blue : Colors.grey,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: _getRankColor(user['rank']),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            '${user['rank']}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          user['name'],
                          style: TextStyle(
                            fontWeight: isCurrentUser ? FontWeight.bold : FontWeight.normal,
                            color: isCurrentUser ? Colors.blue[800] : Colors.black,
                          ),
                        ),
                      ),
                      Text(
                        '${user['points']} puan',
                        style: TextStyle(
                          fontWeight: isCurrentUser ? FontWeight.bold : FontWeight.normal,
                          color: isCurrentUser ? Colors.blue[800] : Colors.black,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            
            const SizedBox(height: 24),
            
            // Your Rank Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue),
              ),
              child: Column(
                children: [
                  const Text(
                    'Sıralamanız',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '#10',
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.blue),
                  ),
                  const SizedBox(height: 8),
                  const Text('1250 puan'),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Challenge Friends Button
            ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Arkadaş davet etme özelliği yakında!')),
                );
              },
              icon: const Icon(Icons.group_add),
              label: const Text('Arkadaşlarını Davet Et'),
            ),
          ],
        ),
      ),
    );
  }

  Color _getRankColor(int rank) {
    switch (rank) {
      case 1:
        return Colors.amber;
      case 2:
        return Colors.grey;
      case 3:
        return Colors.brown;
      default:
        return Colors.blue;
    }
  }
}