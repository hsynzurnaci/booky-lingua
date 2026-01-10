import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';

class ReadingListeningPage extends StatefulWidget {
  const ReadingListeningPage({super.key});

  @override
  State<ReadingListeningPage> createState() => _ReadingListeningPageState();
}

class _ReadingListeningPageState extends State<ReadingListeningPage> {
  double _readingSpeed = 1.0;
  bool _isPlaying = false;
  int _currentPage = 1;
  int _totalPages = 10;
  bool _showVocabularyHighlight = true;
  bool _isBookMode = true; // Book reading mode vs article mode
  bool _isNightMode = false; // Night mode for reading
  int _bookmarkPage = -1; // Bookmark page (-1 means no bookmark)
  
  // Sample vocabulary words with definitions
  List<Map<String, dynamic>> _vocabularyWords = [
    {
      'word': 'mysterious',
      'definition': 'gizemli, esrarengiz',
      'sentence': 'The mysterious forest stretched as far as the eye could see.',
      'translation': 'Gizemli orman gözüyle görülebileceği kadar uzanıyordu.'
    },
    {
      'word': 'stretched',
      'definition': 'uzanmak, uzatmak',
      'sentence': 'The mysterious forest stretched as far as the eye could see.',
      'translation': 'Gizemli orman gözüyle görülebileceği kadar uzanıyordu.'
    },
    {
      'word': 'oaks',
      'definition': 'meşe ağacı',
      'sentence': 'Ancient oaks towered above, their gnarled branches creating a canopy.',
      'translation': 'Kadim meşeler yukarıda yükseliyordu, burkulmuş dalları bir gölge oluşturuyordu.'
    },
    {
      'word': 'sunlight',
      'definition': 'güneş ışığı',
      'sentence': 'The canopy filtered the sunlight.',
      'translation': 'Gölge güneş ışığını süzüyordu.'
    },
    {
      'word': 'prevailed',
      'definition': 'üstünlük sağlamak, galip gelmek',
      'sentence': 'Curiosity always prevailed.',
      'translation': 'Merak her zaman üstün geldi.'
    },
    {
      'word': 'venture',
      'definition': 'girişimde bulunmak, cesurca hareket etmek',
      'sentence': 'Today, she decided to venture into the unknown.',
      'translation': 'Bugün bilinmeyenlere doğru bir girişimde bulunmaya karar verdi.'
    },
    {
      'word': 'warnings',
      'definition': 'uyarılar',
      'sentence': 'Despite her mother\'s warnings.',
      'translation': 'Annesinin uyarılarına rağmen.'
    },
    {
      'word': 'as far as the eye could see',
      'definition': 'gözle görülebileceği kadar',
      'sentence': 'The mysterious forest stretched as far as the eye could see.',
      'translation': 'Gizemli orman gözüyle görülebileceği kadar uzanıyordu.'
    },
    {
      'word': 'ancient',
      'definition': 'kadim, çok eski',
      'sentence': 'Ancient oaks towered above, their gnarled branches creating a canopy.',
      'translation': 'Kadim meşeler yukarıda yükseliyordu, burkulmuş dalları bir gölge oluşturuyordu.'
    },
    {
      'word': 'curiosity',
      'definition': 'merak',
      'sentence': 'Curiosity always prevailed.',
      'translation': 'Merak her zaman üstün geldi.'
    },
    {
      'word': 'towered',
      'definition': 'yükselmek, tepede durmak',
      'sentence': 'Ancient oaks towered above, their gnarled branches creating a canopy.',
      'translation': 'Kadim meşeler yukarıda yükseliyordu, burkulmuş dalları bir gölge oluşturuyordu.'
    },
    {
      'word': 'gnarled',
      'definition': 'eğri büğrü, burkulmuş',
      'sentence': 'Ancient oaks towered above, their gnarled branches creating a canopy.',
      'translation': 'Kadim meşeler yukarıda yükseliyordu, burkulmuş dalları bir gölge oluşturuyordu.'
    },
    {
      'word': 'canopy',
      'definition': 'gölge, üstörtü',
      'sentence': 'Ancient oaks towered above, their gnarled branches creating a canopy.',
      'translation': 'Kadim meşeler yukarıda yükseliyordu, burkulmuş dalları bir gölge oluşturuyordu.'
    },
    {
      'word': 'filtered',
      'definition': 'süzülme, filtreleme',
      'sentence': 'The canopy filtered the sunlight.',
      'translation': 'Gölge güneş ışığını süzüyordu.'
    },
    {
      'word': 'Sarah',
      'definition': 'bir kadın ismi (Sarah)',
      'sentence': 'Sarah had heard the stories since childhood, but curiosity always prevailed.',
      'translation': 'Sarah çocukluğundan beri hikayeleri duymuştu, ama merak her zaman üstün geldi.'
    },
    {
      'word': 'The',
      'definition': 'belirli artikeli',
      'sentence': 'The mysterious forest stretched as far as the eye could see.',
      'translation': 'Gizemli orman gözüyle görülebileceği kadar uzanıyordu.'
    },
    {
      'word': 'forest',
      'definition': 'orman',
      'sentence': 'The mysterious forest stretched as far as the eye could see.',
      'translation': 'Gizemli orman gözüyle görülebileceği kadar uzanıyordu.'
    },
    {
      'word': 'eye',
      'definition': 'göz',
      'sentence': 'The mysterious forest stretched as far as the eye could see.',
      'translation': 'Gizemli orman gözüyle görülebileceği kadar uzanıyordu.'
    },
    {
      'word': 'could',
      'definition': 'edebilmek, mümkün olmak',
      'sentence': 'The mysterious forest stretched as far as the eye could see.',
      'translation': 'Gizemli orman gözüyle görülebileceği kadar uzanıyordu.'
    },
    {
      'word': 'see',
      'definition': 'görmek',
      'sentence': 'The mysterious forest stretched as far as the eye could see.',
      'translation': 'Gizemli orman gözüyle görülebileceği kadar uzanıyordu.'
    },
    {
      'word': 'above',
      'definition': 'yukarıda, üstünde',
      'sentence': 'Ancient oaks towered above, their gnarled branches creating a canopy.',
      'translation': 'Kadim meşeler yukarıda yükseliyordu, burkulmuş dalları bir gölge oluşturuyordu.'
    },
    {
      'word': 'their',
      'definition': 'onların',
      'sentence': 'Ancient oaks towered above, their gnarled branches creating a canopy.',
      'translation': 'Kadim meşeler yukarıda yükseliyordu, burkulmuş dalları bir gölge oluşturuyordu.'
    },
    {
      'word': 'branches',
      'definition': 'dallar',
      'sentence': 'Ancient oaks towered above, their gnarled branches creating a canopy.',
      'translation': 'Kadim meşeler yukarıda yükseliyordu, burkulmuş dalları bir gölge oluşturuyordu.'
    },
    {
      'word': 'creating',
      'definition': 'oluşturmak',
      'sentence': 'Ancient oaks towered above, their gnarled branches creating a canopy.',
      'translation': 'Kadim meşeler yukarıda yükseliyordu, burkulmuş dalları bir gölge oluşturuyordu.'
    },
    {
      'word': 'that',
      'definition': 'ki, o',
      'sentence': 'The canopy filtered the sunlight that came through.',
      'translation': 'Gölge, içinden geçen güneş ışığını süzüyordu.'
    },
    {
      'word': 'It',
      'definition': 'O (zamir)',
      'sentence': 'It was said that those who entered never returned the same.',
      'translation': 'Girenlerin asla aynı şekilde dönmediği söyleniyordu.'
    },
    {
      'word': 'was',
      'definition': 'idi (be fiilinin geçmiş zaman hali)',
      'sentence': 'It was said that those who entered never returned the same.',
      'translation': 'Girenlerin asla aynı şekilde dönmediği söyleniyordu.'
    },
    {
      'word': 'said',
      'definition': 'söylenmek, dedi',
      'sentence': 'It was said that those who entered never returned the same.',
      'translation': 'Girenlerin asla aynı şekilde dönmediği söyleniyordu.'
    },
    {
      'word': 'those',
      'definition': 'onlar, şu kişiler',
      'sentence': 'It was said that those who entered never returned the same.',
      'translation': 'Girenlerin asla aynı şekilde dönmediği söyleniyordu.'
    },
    {
      'word': 'who',
      'definition': 'kim, -en kişi',
      'sentence': 'It was said that those who entered never returned the same.',
      'translation': 'Girenlerin asla aynı şekilde dönmediği söyleniyordu.'
    },
    {
      'word': 'entered',
      'definition': 'girmek',
      'sentence': 'It was said that those who entered never returned the same.',
      'translation': 'Girenlerin asla aynı şekilde dönmediği söyleniyordu.'
    },
    {
      'word': 'never',
      'definition': 'asla, hiçbir zaman',
      'sentence': 'It was said that those who entered never returned the same.',
      'translation': 'Girenlerin asla aynı şekilde dönmediği söyleniyordu.'
    },
    {
      'word': 'returned',
      'definition': 'geri dönmek',
      'sentence': 'It was said that those who entered never returned the same.',
      'translation': 'Girenlerin asla aynı şekilde dönmediği söyleniyordu.'
    },
    {
      'word': 'same',
      'definition': 'aynı',
      'sentence': 'It was said that those who entered never returned the same.',
      'translation': 'Girenlerin asla aynı şekilde dönmediği söyleniyordu.'
    },
    {
      'word': 'had',
      'definition': 'sahip olmak (have fiilinin geçmiş zaman hali)',
      'sentence': 'Sarah had heard the stories since childhood.',
      'translation': 'Sarah çocukluktan beri hikâyeleri duymuştu.'
    },
    {
      'word': 'heard',
      'definition': 'duymak, işitmek',
      'sentence': 'Sarah had heard the stories since childhood.',
      'translation': 'Sarah çocukluktan beri hikâyeleri duymuştu.'
    },
    {
      'word': 'stories',
      'definition': 'hikâyeler',
      'sentence': 'Sarah had heard the stories since childhood.',
      'translation': 'Sarah çocukluktan beri hikâyeleri duymuştu.'
    },
    {
      'word': 'since',
      'definition': '-den beri',
      'sentence': 'Sarah had heard the stories since childhood.',
      'translation': 'Sarah çocukluktan beri hikâyeleri duymuştu.'
    },
    {
      'word': 'childhood',
      'definition': 'çocukluk',
      'sentence': 'Sarah had heard the stories since childhood.',
      'translation': 'Sarah çocukluktan beri hikâyeleri duymuştu.'
    },
    {
      'word': 'but',
      'definition': 'ama, fakat',
      'sentence': 'Sarah had heard the stories since childhood, but curiosity always prevailed.',
      'translation': 'Sarah çocukluktan beri hikâyeleri duymuştu, ama merak her zaman galip geldi.'
    },
    {
      'word': 'always',
      'definition': 'her zaman',
      'sentence': 'Sarah had heard the stories since childhood, but curiosity always prevailed.',
      'translation': 'Sarah çocukluktan beri hikâyeleri duymuştu, ama merak her zaman galip geldi.'
    },
    {
      'word': 'Today',
      'definition': 'bugün',
      'sentence': 'Today, she decided to venture into the unknown.',
      'translation': 'Bugün, bilinmeyene doğru yolculuk etmeye karar verdi.'
    },
    {
      'word': 'she',
      'definition': 'o (dişi zamir)',
      'sentence': 'Today, she decided to venture into the unknown.',
      'translation': 'Bugün, bilinmeyene doğru yolculuk etmeye karar verdi.'
    },
    {
      'word': 'decided',
      'definition': 'karar vermek',
      'sentence': 'Today, she decided to venture into the unknown.',
      'translation': 'Bugün, bilinmeyene doğru yolculuk etmeye karar verdi.'
    },
    {
      'word': 'to',
      'definition': 'ile, -e',
      'sentence': 'Today, she decided to venture into the unknown.',
      'translation': 'Bugün, bilinmeyene doğru yolculuk etmeye karar verdi.'
    },
    {
      'word': 'into',
      'definition': 'içine',
      'sentence': 'Today, she decided to venture into the unknown.',
      'translation': 'Bugün, bilinmeyene doğru yolculuk etmeye karar verdi.'
    },
    {
      'word': 'the',
      'definition': 'belirli artikeli',
      'sentence': 'Today, she decided to venture into the unknown.',
      'translation': 'Bugün, bilinmeyene doğru yolculuk etmeye karar verdi.'
    },
    {
      'word': 'unknown',
      'definition': 'bilinmeyen',
      'sentence': 'Today, she decided to venture into the unknown.',
      'translation': 'Bugün, bilinmeyene doğru yolculuk etmeye karar verdi.'
    },
    {
      'word': 'despite',
      'definition': 'rağmen, rağmen',
      'sentence': 'Today, she decided to venture into the unknown, despite her mother\'s warnings.',
      'translation': 'Bugün, annesinin uyarılarına rağmen bilinmeyene doğru yolculuk etmeye karar verdi.'
    },
    {
      'word': 'her',
      'definition': 'onun',
      'sentence': 'Today, she decided to venture into the unknown, despite her mother\'s warnings.',
      'translation': 'Bugün, annesinin uyarılarına rağmen bilinmeyene doğru yolculuk etmeye karar verdi.'
    },
    {
      'word': 'mother\'s',
      'definition': 'annenin',
      'sentence': 'Today, she decided to venture into the unknown, despite her mother\'s warnings.',
      'translation': 'Bugün, annesinin uyarılarına rağmen bilinmeyene doğru yolculuk etmeye karar verdi.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Okuma ve Dinleme'),
        backgroundColor: Colors.deepPurple,
        actions: [
          IconButton(
            icon: Icon(_showVocabularyHighlight ? Icons.visibility : Icons.visibility_off),
            onPressed: () {
              setState(() {
                _showVocabularyHighlight = !_showVocabularyHighlight;
              });
            },
          ),
          IconButton(
            icon: Icon(_isNightMode ? Icons.wb_sunny : Icons.nightlight_round),
            onPressed: () {
              setState(() {
                _isNightMode = !_isNightMode;
              });
            },
          ),
          IconButton(
            icon: Icon(_bookmarkPage == _currentPage ? Icons.bookmark : Icons.bookmark_border),
            onPressed: () {
              setState(() {
                _bookmarkPage = _bookmarkPage == _currentPage ? -1 : _currentPage;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    _bookmarkPage == _currentPage 
                      ? 'Sayfa yer imi olarak kaydedildi' 
                      : 'Yer imi kaldırıldı',
                  ),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            onSelected: (String result) {
              setState(() {
                if (result == 'book') {
                  _isBookMode = true;
                } else if (result == 'article') {
                  _isBookMode = false;
                }
              });
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              const PopupMenuItem<String>(
                value: 'book',
                child: Text('Kitap Modu'),
              ),
              const PopupMenuItem<String>(
                value: 'article',
                child: Text('Makale Modu'),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // Book cover and info in book mode
          if (_isBookMode)
            Container(
              padding: const EdgeInsets.all(16.0),
              color: _isNightMode ? Colors.grey[800] : Colors.deepPurple[50],
              child: Row(
                children: [
                  // Book cover
                  Container(
                    width: 80,
                    height: 120,
                    decoration: BoxDecoration(
                      color: _isNightMode ? Colors.brown[700] : Colors.brown[300],
                      borderRadius: BorderRadius.circular(4),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          spreadRadius: 1,
                          blurRadius: 3,
                          offset: const Offset(2, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.menu_book,
                          color: Colors.white,
                          size: 40,
                        ),
                        const SizedBox(height: 8),
                        Container(
                          height: 2,
                          width: 60,
                          color: Colors.white.withOpacity(0.7),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          height: 2,
                          width: 40,
                          color: Colors.white.withOpacity(0.7),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Book info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Gizemli Orman',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: _isNightMode ? Colors.grey[300] : Colors.black,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Yazar: Jane Doe',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 8),
                        LinearProgressIndicator(
                          value: _currentPage / _totalPages,
                          backgroundColor: _isNightMode ? Colors.grey[700] : Colors.grey[300],
                          valueColor: AlwaysStoppedAnimation<Color>(
                            _isNightMode ? Colors.deepPurple[300]! : Colors.deepPurple,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'İlerleme: $_currentPage/$_totalPages',
                          style: TextStyle(
                            fontSize: 14,
                            color: _isNightMode ? Colors.grey[400] : Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          
          // Book content display area
          Expanded(
            flex: 3,
            child: Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: _isNightMode 
                  ? Colors.grey[800] 
                  : (_isBookMode ? Colors.amber[50] : Colors.white),
                borderRadius: _isBookMode ? BorderRadius.circular(4) : null,
                border: _isBookMode 
                  ? Border.all(color: Colors.grey[300]!, width: 1)
                  : null,
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (!_isBookMode)
                      Text(
                        'Makale Başlığı: Okumanın Faydaları',
                        style: TextStyle(
                          fontSize: 24, 
                          fontWeight: FontWeight.bold,
                          color: _isNightMode ? Colors.grey[300] : Colors.black,
                        ),
                      ),
                    if (!_isBookMode)
                      const SizedBox(height: 16),
                    RichText(
                      text: TextSpan(
                        style: TextStyle(
                          fontSize: _isBookMode ? 18 : 16,
                          color: _isNightMode ? Colors.grey[300] : Colors.black87,
                          height: _isBookMode ? 1.8 : 1.6,
                          fontFamily: _isBookMode ? 'Georgia' : 'Arial',
                        ),
                        children: _buildHighlightedText(),
                      ),
                    ),
                    
                    // AI Assistant Section
                    const SizedBox(height: 20),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: _isNightMode ? Colors.blue[900] : Colors.blue[50],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.blue),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Yapay Zeka Asistanı',
                            style: TextStyle(
                              fontWeight: FontWeight.bold, 
                              fontSize: 18,
                              color: _isNightMode ? Colors.grey[300] : Colors.black,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Bu bölümde anlamadığınız kelimeler veya cümleler hakkında yardım alabilirsiniz.',
                            style: TextStyle(
                              fontSize: 14,
                              color: _isNightMode ? Colors.grey[400] : Colors.black,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  decoration: InputDecoration(
                                    hintText: 'Bir kelime veya cümle yazın...',
                                    hintStyle: TextStyle(
                                      color: _isNightMode ? Colors.grey[500] : Colors.grey[400],
                                    ),
                                    border: const OutlineInputBorder(),
                                    filled: true,
                                    fillColor: _isNightMode ? Colors.grey[700] : Colors.white,
                                  ),
                                  onSubmitted: (text) {
                                    if (text.isNotEmpty) {
                                      _showAIResponse(text);
                                    }
                                  },
                                ),
                              ),
                              const SizedBox(width: 8),
                              IconButton(
                                icon: const Icon(Icons.send),
                                onPressed: () {
                                  // In a real app, this would connect to an AI service
                                  _showAIResponse('Yapay zeka yanıtı örneği');
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          
          // Audio controls
          Container(
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: _isNightMode 
                ? Colors.grey[800] 
                : Theme.of(context).cardColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              children: [
                // Progress bar
                Row(
                  children: [
                    Text(
                      '$_currentPage',
                      style: TextStyle(
                        color: _isNightMode ? Colors.grey[300] : Colors.black,
                      ),
                    ),
                    Expanded(
                      child: Slider(
                        value: _currentPage.toDouble(),
                        min: 1,
                        max: _totalPages.toDouble(),
                        onChanged: (value) {
                          setState(() {
                            _currentPage = value.toInt();
                          });
                        },
                      ),
                    ),
                    Text(
                      '$_totalPages',
                      style: TextStyle(
                        color: _isNightMode ? Colors.grey[300] : Colors.black,
                      ),
                    ),
                  ],
                ),
                
                // Playback controls
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.skip_previous),
                      onPressed: () {
                        if (_currentPage > 1) {
                          setState(() {
                            _currentPage--;
                          });
                        }
                      },
                    ),
                    FloatingActionButton(
                      onPressed: () {
                        setState(() {
                          _isPlaying = !_isPlaying;
                        });
                      },
                      child: Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
                    ),
                    IconButton(
                      icon: const Icon(Icons.skip_next),
                      onPressed: () {
                        if (_currentPage < _totalPages) {
                          setState(() {
                            _currentPage++;
                          });
                        }
                      },
                    ),
                  ],
                ),
                
                // Speed control
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Hız:',
                      style: TextStyle(
                        color: _isNightMode ? Colors.grey[300] : Colors.black,
                      ),
                    ),
                    Slider(
                      value: _readingSpeed,
                      min: 0.5,
                      max: 2.0,
                      divisions: 15,
                      label: '${_readingSpeed}x',
                      onChanged: (value) {
                        setState(() {
                          _readingSpeed = value;
                        });
                      },
                    ),
                    Text(
                      '${_readingSpeed}x',
                      style: TextStyle(
                        color: _isNightMode ? Colors.grey[300] : Colors.black,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<TextSpan> _buildHighlightedText() {
    // Sample text with highlighted vocabulary words
    List<Map<String, dynamic>> textParts = [
      {'text': 'The ', 'highlight': false},
      {'text': 'mysterious', 'highlight': _showVocabularyHighlight},
      {'text': ' forest ', 'highlight': false},
      {'text': 'stretched', 'highlight': _showVocabularyHighlight},
      {'text': ' ', 'highlight': false},
      {'text': 'as far as the eye could see', 'highlight': _showVocabularyHighlight},
      {'text': '. ', 'highlight': false},
      {'text': 'Ancient', 'highlight': _showVocabularyHighlight},
      {'text': ' ', 'highlight': false},
      {'text': 'oaks', 'highlight': _showVocabularyHighlight},
      {'text': ' ', 'highlight': false},
      {'text': 'towered', 'highlight': _showVocabularyHighlight},
      {'text': ' above, their ', 'highlight': false},
      {'text': 'gnarled', 'highlight': _showVocabularyHighlight},
      {'text': ' branches creating a ', 'highlight': false},
      {'text': 'canopy', 'highlight': _showVocabularyHighlight},
      {'text': ' that ', 'highlight': false},
      {'text': 'filtered', 'highlight': _showVocabularyHighlight},
      {'text': ' the ', 'highlight': false},
      {'text': 'sunlight', 'highlight': _showVocabularyHighlight},
      {'text': '. It was said that those who entered never returned the same.\n\n', 'highlight': false},
      {'text': 'Sarah', 'highlight': _showVocabularyHighlight},
      {'text': ' had heard the stories since childhood, but ', 'highlight': false},
      {'text': 'curiosity', 'highlight': _showVocabularyHighlight},
      {'text': ' always ', 'highlight': false},
      {'text': 'prevailed', 'highlight': _showVocabularyHighlight},
      {'text': '. Today, she decided to ', 'highlight': false},
      {'text': 'venture', 'highlight': _showVocabularyHighlight},
      {'text': ' into the unknown, despite her mother\'s ', 'highlight': false},
      {'text': 'warnings', 'highlight': _showVocabularyHighlight},
      {'text': '.', 'highlight': false},
    ];

    return textParts.map((part) {
      return TextSpan(
        text: part['text'],
        style: part['highlight'] 
          ? TextStyle(
              backgroundColor: _isNightMode ? Colors.yellow[700] : Colors.yellow,
              fontWeight: FontWeight.bold,
              color: _isNightMode ? Colors.grey[900] : Colors.black,
            )
          : null,
        recognizer: part['highlight'] 
          ? (TapGestureRecognizer()..onTap = () {
              // Show definition when tapped
              _showWordDefinition(part['text']);
            })
          : null,
      );
    }).toList();
  }
  
  void _showWordDefinition(String word) {
    // Find the word in our vocabulary
    var vocabularyWord = _vocabularyWords.firstWhere(
      (w) => w['word'] == word,
      orElse: () => {
        'word': word,
        'definition': 'Tanım bulunamadı',
        'sentence': '',
        'translation': ''
      },
    );
    
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(vocabularyWord['word']),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Anlam: ${vocabularyWord['definition']}'),
              const SizedBox(height: 8),
              Text('Cümle: ${vocabularyWord['sentence']}'),
              const SizedBox(height: 8),
              Text('Çeviri: ${vocabularyWord['translation']}'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Kapat'),
            ),
            ElevatedButton(
              onPressed: () {
                _saveWordToDictionary(vocabularyWord);
                Navigator.of(context).pop();
              },
              child: const Text('Sözlüğe Kaydet'),
            ),
          ],
        );
      },
    );
  }
  
  void _saveWordToDictionary(Map<String, dynamic> word) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${word['word']} sözlüğe kaydedildi!'),
        duration: const Duration(seconds: 2),
      ),
    );
    
    // In a real app, this would save to a database or shared preferences
  }
  
  void _showAIResponse(String query) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('AI Yanıtı: "$query" için açıklama sağlanıyor...'),
        duration: const Duration(seconds: 3),
      ),
    );
    
    // In a real app, this would connect to an AI service
  }
}