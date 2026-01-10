import 'package:flutter/material.dart';

class MucadelePage extends StatefulWidget {
  const MucadelePage({super.key});

  @override
  State<MucadelePage> createState() => _MucadelePageState();
}

class _MucadelePageState extends State<MucadelePage> {
  // Sample friends data
  List<Map<String, dynamic>> _friends = [
    {'name': 'Ahmet Yılmaz', 'online': true, 'level': 15, 'points': 2450},
    {'name': 'Ayşe Demir', 'online': true, 'level': 12, 'points': 2100},
    {'name': 'Mehmet Kaya', 'online': false, 'level': 18, 'points': 1950},
    {'name': 'Elif Şahin', 'online': true, 'level': 10, 'points': 1800},
    {'name': 'Fatma Özkan', 'online': false, 'level': 8, 'points': 1650},
  ];
  
  // Sample challenges
  List<Map<String, dynamic>> _challenges = [
    {
      'id': 1,
      'title': 'Günlük 100 kelime',
      'description': '100 yeni kelime öğren',
      'reward': '50 puan',
      'participants': 5,
      'deadline': '2 gün kaldı',
      'joined': true,
    },
    {
      'id': 2,
      'title': 'Saatlik konuşma',
      'description': '1 saat İngilizce konuşma',
      'reward': '75 puan',
      'participants': 3,
      'deadline': '5 gün kaldı',
      'joined': false,
    },
    {
      'id': 3,
      'title': 'Okuma maratonu',
      'description': '10 sayfa oku',
      'reward': '30 puan',
      'participants': 8,
      'deadline': '1 gün kaldı',
      'joined': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mücadeleler'),
        centerTitle: true,
        backgroundColor: Colors.red,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              _showCreateChallengeDialog();
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Active Challenges
            const Text(
              'Aktif Mücadeleler',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            
            // Challenges List
            Expanded(
              child: ListView.builder(
                itemCount: _challenges.length,
                itemBuilder: (context, index) {
                  var challenge = _challenges[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                challenge['title'],
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  challenge['reward'],
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(challenge['description']),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${challenge['participants']} katılımcı',
                                style: const TextStyle(color: Colors.grey),
                              ),
                              Text(
                                challenge['deadline'],
                                style: const TextStyle(color: Colors.orange),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              ElevatedButton(
                                onPressed: () {
                                  if (challenge['joined']) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('Zaten bu mücadeleye katıldınız!'),
                                      ),
                                    );
                                  } else {
                                    setState(() {
                                      challenge['joined'] = true;
                                      challenge['participants'] += 1;
                                    });
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('Mücadeleye katıldınız!'),
                                      ),
                                    );
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: challenge['joined']
                                      ? Colors.green
                                      : Colors.blue,
                                ),
                                child: Text(
                                  challenge['joined'] ? 'Katılındı' : 'Katıl',
                                ),
                              ),
                              const SizedBox(width: 8),
                              OutlinedButton(
                                onPressed: () {
                                  _showInviteFriendsDialog(challenge);
                                },
                                child: const Text('Arkadaş Davet Et'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  void _showCreateChallengeDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Yeni Mücadele Oluştur'),
          content: const Text('Bu özellik yakında gelecek!'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Kapat'),
            ),
          ],
        );
      },
    );
  }
  
  void _showInviteFriendsDialog(Map<String, dynamic> challenge) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Arkadaşlarını Davet Et'),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: _friends.length,
              itemBuilder: (context, index) {
                var friend = _friends[index];
                return CheckboxListTile(
                  title: Text(friend['name']),
                  subtitle: Text(
                    friend['online'] ? 'Çevrimiçi' : 'Çevrimdışı',
                    style: TextStyle(
                      color: friend['online'] ? Colors.green : Colors.grey,
                    ),
                  ),
                  value: false,
                  onChanged: (bool? value) {
                    // In a real app, this would send an invitation
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${friend['name']} adlı arkadaşınıza davet gönderildi!'),
                      ),
                    );
                    Navigator.of(context).pop();
                  },
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Kapat'),
            ),
          ],
        );
      },
    );
  }
}