import 'package:flutter/material.dart';
import 'translation_page.dart';
import 'reading_listening_page.dart';

class SozlukPage extends StatefulWidget {
  const SozlukPage({super.key});

  @override
  State<SozlukPage> createState() => _SozlukPageState();
}

class _SozlukPageState extends State<SozlukPage> {
  // Sample saved words from reading/listening
  List<Map<String, dynamic>> _savedWords = [
    {'word': 'mysterious', 'meaning': 'gizemli', 'sentence': 'The mysterious forest stretched as far as the eye could see.', 'source': 'Chapter 1'},
    {'word': 'stretched', 'meaning': 'uzanmak', 'sentence': 'The mysterious forest stretched as far as the eye could see.', 'source': 'Chapter 1'},
    {'word': 'oaks', 'meaning': 'meşeler', 'sentence': 'Ancient oaks towered above, their gnarled branches creating a canopy.', 'source': 'Chapter 1'},
    {'word': 'sunlight', 'meaning': 'güneş ışığı', 'sentence': 'The canopy filtered the sunlight.', 'source': 'Chapter 1'},
    {'word': 'prevailed', 'meaning': 'üstünlük sağlamak', 'sentence': 'Curiosity always prevailed.', 'source': 'Chapter 1'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sözlük'),
        backgroundColor: Colors.indigo,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              // Navigate to reading/listening to collect more words
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ReadingListeningPage()),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Kelime ara...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
          ),
          
          // Saved words list
          Expanded(
            child: ListView.builder(
              itemCount: _savedWords.length,
              itemBuilder: (context, index) {
                var word = _savedWords[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    title: Text(
                      word['word'],
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(word['meaning']),
                        const SizedBox(height: 4),
                        Text(
                          '"${word['sentence']}"',
                          style: const TextStyle(fontStyle: FontStyle.italic, fontSize: 12),
                        ),
                        Text(
                          word['source'],
                          style: const TextStyle(fontSize: 10, color: Colors.grey),
                        ),
                      ],
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.translate),
                      onPressed: () {
                        // Open translation for this word
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => TranslationPage(),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          ),
          
          // Button to access reading/listening
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ReadingListeningPage()),
                );
              },
              icon: const Icon(Icons.menu_book),
              label: const Text('Okuma ve Dinleme'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ),
        ],
      ),
    );
  }
}