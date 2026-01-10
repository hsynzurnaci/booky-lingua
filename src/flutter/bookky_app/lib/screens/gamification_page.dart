import 'package:flutter/material.dart';

class GamificationPage extends StatefulWidget {
  const GamificationPage({super.key});

  @override
  State<GamificationPage> createState() => _GamificationPageState();
}

class _GamificationPageState extends State<GamificationPage> {
  int _totalPoints = 1250;
  int _dailyGoal = 50;
  int _dailyProgress = 35;
  int _weeklyGoal = 350;
  int _weeklyProgress = 280;
  List<Map<String, dynamic>> _badges = [
    {'name': 'Kelime Avcısı', 'icon': Icons.search, 'earned': true},
    {'name': 'Okuyucu', 'icon': Icons.menu_book, 'earned': true},
    {'name': 'Konuşkan', 'icon': Icons.record_voice_over, 'earned': false},
    {'name': 'Çevirmen', 'icon': Icons.translate, 'earned': false},
    {'name': 'Dakika Dakika', 'icon': Icons.timer, 'earned': true},
    {'name': 'Süper Başarı', 'icon': Icons.star, 'earned': false},
  ];
  
  List<Map<String, dynamic>> _leaderboard = [
    {'name': 'Ali Yılmaz', 'points': 2450, 'rank': 1},
    {'name': 'Ayşe Demir', 'points': 2100, 'rank': 2},
    {'name': 'Mehmet Kaya', 'points': 1950, 'rank': 3},
    {'name': 'Elif Şahin', 'points': 1800, 'rank': 4},
    {'name': 'Fatma Özkan', 'points': 1650, 'rank': 5},
    {'name': 'Sen', 'points': 1250, 'rank': 6, 'isCurrentUser': true},
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Oyunlaştırma'),
          backgroundColor: Colors.purple,
          bottom: const TabBar(
            tabs: [
              Tab(text: 'İstatistikler'),
              Tab(text: 'Liderlik'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Statistics Tab
            _buildStatisticsTab(),
            // Leaderboard Tab
            _buildLeaderboardTab(),
          ],
        ),
      ),
    );
  }

  Widget _buildStatisticsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Total Points
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.amber[50],
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.amber),
            ),
            child: Column(
              children: [
                const Text(
                  'Toplam Puan',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  '$_totalPoints',
                  style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.amber),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Daily Goal
          _buildGoalCard(
            title: 'Günlük Hedef',
            current: _dailyProgress,
            goal: _dailyGoal,
            color: Colors.blue,
          ),
          
          const SizedBox(height: 16),
          
          // Weekly Goal
          _buildGoalCard(
            title: 'Haftalık Hedef',
            current: _weeklyProgress,
            goal: _weeklyGoal,
            color: Colors.green,
          ),
          
          const SizedBox(height: 24),
          
          // Badges Section
          const Text(
            'Rozetler',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          
          const SizedBox(height: 16),
          
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: _badges.length,
            itemBuilder: (context, index) {
              var badge = _badges[index];
              return Container(
                decoration: BoxDecoration(
                  color: badge['earned'] ? Colors.white : Colors.grey[300],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: badge['earned'] ? Colors.purple : Colors.grey,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      badge['icon'],
                      size: 40,
                      color: badge['earned'] ? Colors.purple : Colors.grey,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      badge['name'],
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        color: badge['earned'] ? Colors.black : Colors.grey,
                        fontWeight: badge['earned'] ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildGoalCard({
    required String title,
    required int current,
    required int goal,
    required Color color,
  }) {
    double progress = current / goal;
    if (progress > 1.0) progress = 1.0;
    
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color),
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.grey[300],
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
          const SizedBox(height: 8),
          Text('$current / $goal'),
        ],
      ),
    );
  }

  Widget _buildLeaderboardTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Liderlik Tablosu',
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
          
          // Challenge Friends Button
          ElevatedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Arkadaş ekleme özelliği yakında!')),
              );
            },
            icon: const Icon(Icons.group_add),
            label: const Text('Arkadaş Ekle'),
          ),
        ],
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