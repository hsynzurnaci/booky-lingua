import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

class MusicIntegrationPage extends StatefulWidget {
  const MusicIntegrationPage({super.key});

  @override
  State<MusicIntegrationPage> createState() => _MusicIntegrationPageState();
}

class _MusicIntegrationPageState extends State<MusicIntegrationPage> {
  List<Map<String, dynamic>> _songs = [
    {
      'title': 'Shape of You',
      'artist': 'Ed Sheeran',
      'album': '÷ (Divide)',
      'language': 'İngilizce',
      'difficulty': 'Orta',
      'vocabularyCount': 12,
      'genre': 'Pop',
      'year': 2017,
      'lyrics': '''The club isn't the best place to find a lover
So the bar is where I go
Me and my friends at the table doing shots
Drinking fast and then we talk slow
Come over and start up a conversation with just me
And trust me I'll give it a chance now
Take my hand, stop, put Van the Man on the jukebox
And then we start to dance, and now I'm singing like''',
      'translatedLyrics': '''Bir aşık bulmak için gece kulübü en iyi yer değil
Bu yüzden bara gidiyorum
Arkadaşlarım ve ben masada içki içiyoruz
Hızlı içiyor sonra yavaşça konuşuyoruz
Gel yanıma otur ve sadece benimle konuşmaya başla
Ve bana güven, şansa bırakacağım
Elimi tut, dur, jukebox'a Van Morrison koy
Ve sonra dans etmeye başlıyoruz, şimdi şöyle şarkı söylüyorum'''
    },
    {
      'title': 'Blinding Lights',
      'artist': 'The Weeknd',
      'album': 'After Hours',
      'language': 'İngilizce',
      'difficulty': 'Kolay',
      'vocabularyCount': 8,
      'genre': 'Synth-pop',
      'year': 2020,
      'lyrics': '''I've been blind, I've been blind
I've been blind, I've been blind
I've been blind, I've been blind
I've been blind, I've been blind
I've been blind, I've been blind
I've been blind, I've been blind
I've been blind, I've been blind
I've been blind, I've been blind''',
      'translatedLyrics': '''Kör oldum, kör oldum
Kör oldum, kör oldum
Kör oldum, kör oldum
Kör oldum, kör oldum
Kör oldum, kör oldum
Kör oldum, kör oldum
Kör oldum, kör oldum
Kör oldum, kör oldum'''
    },
    {
      'title': 'Dance Monkey',
      'artist': 'Tones and I',
      'album': 'The Kids Are Coming',
      'language': 'İngilizce',
      'difficulty': 'Kolay',
      'vocabularyCount': 15,
      'genre': 'Indie Pop',
      'year': 2019,
      'lyrics': '''They say oh my god I see the way you shine
Take your hands my dear and place them both in mine
You know you stopped me dead while I was passing by
And now I beg to see you dance just one more time''',
      'translatedLyrics': '''Diyorlar ya tanrım senin parladığını görüyorum
Sevgilim ellerini al ve ikisini de avuçlarıma koy
Geçerken beni tamamen durdurduğunu biliyorsun
Ve şimdi senden bir kez daha dans etmeni rica ediyorum'''
    },
    {
      'title': 'Someone Like You',
      'artist': 'Adele',
      'album': '21',
      'language': 'İngilizce',
      'difficulty': 'Zor',
      'vocabularyCount': 18,
      'genre': 'Soul',
      'year': 2011,
      'lyrics': '''I heard that you're settled down
That you found a girl and you're married now
I heard that your dreams came true
Guess she gave you things I didn't give to you''',
      'translatedLyrics': '''Duymuşum artık yerleştiğin
Bir kız bulduğunu ve artık evli olduğunu
Hayallerinin gerçek olduğunu duydum
Sanırım sana benim veremediklerimi verdi'''
    },
    {
      'title': 'Bohemian Rhapsody',
      'artist': 'Queen',
      'album': 'A Night at the Opera',
      'language': 'İngilizce',
      'difficulty': 'Zor',
      'vocabularyCount': 25,
      'genre': 'Rock',
      'year': 1975,
      'lyrics': '''Is this the real life?
Is this just fantasy?
Caught in a landslide
No escape from reality''',
      'translatedLyrics': '''Bu gerçek hayat mı?
Yoksa sadece bir hayal mi?
Heyelanın içindeyim
Gerçeklikten kaçış yok'''
    },
  ];
  
  List<Map<String, dynamic>> _savedWords = [
    {'word': 'blinding', 'meaning': 'göz kamaştırıcı', 'song': 'Blinding Lights', 'example': 'The blinding lights of the city were mesmerizing.'},
    {'word': 'shape', 'meaning': 'şekil', 'song': 'Shape of You', 'example': 'I love the shape of you, we push and pull like a magnet do.'},
    {'word': 'dance', 'meaning': 'dans', 'song': 'Dance Monkey', 'example': 'Oh, dance for me, dance for me, dance for me, oh-oh-oh'},
    {'word': 'someone', 'meaning': 'birisi', 'song': 'Someone Like You', 'example': 'I heard that you\'re settled down, that you found a girl and you\'re married now.'},
    {'word': 'bohemian', 'meaning': 'bohem', 'song': 'Bohemian Rhapsody', 'example': 'Is this the real life? Is this just fantasy?'},
  ];
  
  // New song form fields
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _artistController = TextEditingController();
  final TextEditingController _albumController = TextEditingController();
  final TextEditingController _lyricsController = TextEditingController();
  final TextEditingController _translatedLyricsController = TextEditingController();
  String _selectedGenre = 'Pop';
  String _selectedDifficulty = 'Orta';
  int _selectedYear = 2023;
  String? _selectedFilePath;
  String? _selectedFileName;
  
  // Filter options
  String _filterGenre = 'Tümü';
  String _filterDifficulty = 'Tümü';
  
  List<String> _genres = ['Tümü', 'Pop', 'Rock', 'Soul', 'Synth-pop', 'Indie Pop'];
  List<String> _difficulties = ['Tümü', 'Kolay', 'Orta', 'Zor'];
  List<int> _years = List.generate(20, (index) => 2023 - index);

  @override
  void initState() {
    super.initState();
  }
  
  @override
  void dispose() {
    _titleController.dispose();
    _artistController.dispose();
    _albumController.dispose();
    _lyricsController.dispose();
    _translatedLyricsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4, // Added new tab for adding songs
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Müzik Entegrasyonu'),
          backgroundColor: Colors.pink,
          elevation: 4,
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Şarkılar'),
              Tab(text: 'Kelime Çalışması'),
              Tab(text: 'İstatistikler'),
              Tab(text: 'Şarkı Ekle'), // New tab
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Songs Tab
            _buildSongsTab(),
            // Vocabulary Tab
            _buildVocabularyTab(),
            // Statistics Tab
            _buildStatisticsTab(),
            // Add Song Tab
            _buildAddSongTab(),
          ],
        ),
      ),
    );
  }

  Widget _buildSongsTab() {
    List<Map<String, dynamic>> filteredSongs = _songs.where((song) {
      bool genreMatch = _filterGenre == 'Tümü' || song['genre'] == _filterGenre;
      bool difficultyMatch = _filterDifficulty == 'Tümü' || song['difficulty'] == _filterDifficulty;
      return genreMatch && difficultyMatch;
    }).toList();
    
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          // Header section
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.pink[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.pink[100]!),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'İngilizce Öğrenmek İçin Şarkılar',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Seviyenize uygun şarkılarla kelime ve telaffuz pratiği yapın',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Filters with improved styling
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[300]!),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Filtrele',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey[300]!),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: _filterGenre,
                            items: _genres.map((String genre) {
                              return DropdownMenuItem<String>(
                                value: genre,
                                child: Text(genre),
                              );
                            }).toList(),
                            onChanged: (String? newValue) {
                              setState(() {
                                _filterGenre = newValue!;
                              });
                            },
                            isExpanded: true,
                            icon: const Icon(Icons.arrow_drop_down, color: Colors.pink),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey[300]!),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: _filterDifficulty,
                            items: _difficulties.map((String difficulty) {
                              return DropdownMenuItem<String>(
                                value: difficulty,
                                child: Text(difficulty),
                              );
                            }).toList(),
                            onChanged: (String? newValue) {
                              setState(() {
                                _filterDifficulty = newValue!;
                              });
                            },
                            isExpanded: true,
                            icon: const Icon(Icons.arrow_drop_down, color: Colors.pink),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Song list with improved styling
          Expanded(
            child: ListView.builder(
              itemCount: filteredSongs.length,
              itemBuilder: (context, index) {
                var song = filteredSongs[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey[200]!),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                color: Colors.pink[100],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Center(
                                child: Icon(
                                  Icons.music_note,
                                  size: 30,
                                  color: Colors.pink,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    song['title'],
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${song['artist']} • ${song['album']}',
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: 12),
                        
                        // Tags
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.blue[100],
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                song['language'],
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.blue,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: _getDifficultyColor(song['difficulty']),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                song['difficulty'],
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.black87,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.purple[100],
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                song['genre'],
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.purple,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.orange[100],
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                '${song['year']}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.orange,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: 16),
                        
                        // Lyrics preview
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.grey[50],
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.grey[200]!),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Şarkı Sözleri (Önizleme):',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                song['lyrics'].split('\n')[0],
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.black87,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 16),
                        
                        // Action buttons
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                color: Colors.grey[100],
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                '${song['vocabularyCount']} kelime',
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.black87,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Row(
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: Colors.green,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: IconButton(
                                    icon: const Icon(
                                      Icons.play_arrow,
                                      size: 20,
                                      color: Colors.white,
                                    ),
                                    onPressed: () {
                                      _showLyricsDialog(song);
                                    },
                                    padding: EdgeInsets.zero,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: Colors.pink,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: IconButton(
                                    icon: const Icon(
                                      Icons.library_add,
                                      size: 20,
                                      color: Colors.white,
                                    ),
                                    onPressed: () {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text('${song['title']} kütüphaneye eklendi'),
                                          backgroundColor: Colors.pink,
                                        ),
                                      );
                                    },
                                    padding: EdgeInsets.zero,
                                  ),
                                ),
                              ],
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
    );
  }

  void _showLyricsDialog(Map<String, dynamic> song) {
    bool showTranslation = false;
    
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text(song['title']),
              content: SizedBox(
                width: double.maxFinite,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${song['artist']} • ${song['album']}',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Şarkı Sözleri:',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Switch(
                          value: showTranslation,
                          onChanged: (value) {
                            setState(() {
                              showTranslation = value;
                            });
                          },
                          activeColor: Colors.pink,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Container(
                      constraints: const BoxConstraints(maxHeight: 300),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey[300]!),
                      ),
                      child: SingleChildScrollView(
                        child: Text(
                          showTranslation ? song['translatedLyrics'] : song['lyrics'],
                          style: const TextStyle(
                            fontSize: 16,
                            height: 1.5,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${song['title']} çalınıyor...'),
                        backgroundColor: Colors.green,
                      ),
                    );
                    Navigator.of(context).pop();
                  },
                  child: const Text('Dinle'),
                ),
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
      },
    );
  }

  Widget _buildVocabularyTab() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          // Header section
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blue[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.blue[100]!),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Kelime Çalışması',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Şarkılardan öğrendiğiniz kelimeleri burada gözden geçirin',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Search bar with improved styling
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.grey[300]!),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const TextField(
              decoration: InputDecoration(
                hintText: 'Kelime ara...',
                hintStyle: TextStyle(color: Colors.grey),
                prefixIcon: Icon(Icons.search, color: Colors.grey),
                border: InputBorder.none,
              ),
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Saved words list with improved styling
          Expanded(
            child: ListView.builder(
              itemCount: _savedWords.length,
              itemBuilder: (context, index) {
                var word = _savedWords[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey[200]!),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: ExpansionTile(
                    title: Text(
                      word['word'],
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    subtitle: Text(
                      '${word['meaning']} (${word['song']})',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Örnek Cümle:',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.grey[50],
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.grey[200]!),
                              ),
                              child: Text(
                                word['example'],
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Colors.black87,
                                  height: 1.4,
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: Colors.blue,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: IconButton(
                                    icon: const Icon(
                                      Icons.volume_up,
                                      size: 20,
                                      color: Colors.white,
                                    ),
                                    onPressed: () {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text('${word['word']} telaffuzu çalınıyor...'),
                                          backgroundColor: Colors.blue,
                                        ),
                                      );
                                    },
                                    padding: EdgeInsets.zero,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: Colors.green,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: IconButton(
                                    icon: const Icon(
                                      Icons.translate,
                                      size: 20,
                                      color: Colors.white,
                                    ),
                                    onPressed: () {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text('${word['word']} çevriliyor...'),
                                          backgroundColor: Colors.green,
                                        ),
                                      );
                                    },
                                    padding: EdgeInsets.zero,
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
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatisticsTab() {
    // Calculate statistics
    int totalWords = _savedWords.length;
    int totalSongs = _songs.length;
    
    // Difficulty distribution
    Map<String, int> difficultyCount = {'Kolay': 0, 'Orta': 0, 'Zor': 0};
    for (var song in _songs) {
      difficultyCount[song['difficulty']] = (difficultyCount[song['difficulty']] ?? 0) + 1;
    }
    
    // Genre distribution
    Map<String, int> genreCount = {};
    for (var song in _songs) {
      genreCount[song['genre']] = (genreCount[song['genre']] ?? 0) + 1;
    }
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header section
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.purple[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.purple[100]!),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'İstatistikler',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.purple,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Öğrenme ilerlemenizi takip edin',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Summary stats with improved styling
          Row(
            children: [
              _buildStatCard('Toplam Şarkı', '$totalSongs', Icons.music_note, Colors.pink),
              const SizedBox(width: 16),
              _buildStatCard('Kayıtlı Kelime', '$totalWords', Icons.book, Colors.blue),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Difficulty chart with improved styling
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[200]!),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Zorluk Dağılımı',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  height: 150,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey[200]!),
                  ),
                  child: Row(
                    children: [
                      _buildChartBar('Kolay', difficultyCount['Kolay'] ?? 0, Colors.green, totalSongs),
                      const SizedBox(width: 16),
                      _buildChartBar('Orta', difficultyCount['Orta'] ?? 0, Colors.orange, totalSongs),
                      const SizedBox(width: 16),
                      _buildChartBar('Zor', difficultyCount['Zor'] ?? 0, Colors.red, totalSongs),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Genre distribution with improved styling
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[200]!),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Tür Dağılımı',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  height: 200,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey[200]!),
                  ),
                  child: ListView.builder(
                    itemCount: genreCount.keys.length,
                    itemBuilder: (context, index) {
                      String genre = genreCount.keys.elementAt(index);
                      int count = genreCount[genre] ?? 0;
                      return _buildGenreRow(genre, count, totalSongs);
                    },
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Recent activity with improved styling
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[200]!),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Son Aktiviteler',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.blue[100]!),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '• Blinding Lights şarkısından 3 kelime kaydedildi',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        '• Shape of You şarkısı kütüphaneye eklendi',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        '• Someone Like You şarkısının telaffuzu çalışıldı',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddSongTab() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header section
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.green[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.green[100]!),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Yeni Şarkı Ekle',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Telefonunuzdan şarkı yükleyerek kişiselleştirilmiş öğrenme deneyimi oluşturun',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // File picker section
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[300]!),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Şarkı Dosyası Seç',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey[300]!),
                        ),
                        child: Text(
                          _selectedFileName ?? 'Dosya seçilmedi',
                          style: TextStyle(
                            color: _selectedFileName != null ? Colors.black87 : Colors.grey,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: _pickAudioFile,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        'Gözat',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Desteklenen formatlar: MP3, WAV, M4A',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Form fields
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Title
                  _buildTextField(_titleController, 'Şarkı Adı', Icons.music_note),
                  const SizedBox(height: 16),
                  
                  // Artist
                  _buildTextField(_artistController, 'Sanatçı', Icons.person),
                  const SizedBox(height: 16),
                  
                  // Album
                  _buildTextField(_albumController, 'Albüm', Icons.album),
                  const SizedBox(height: 16),
                  
                  // Genre dropdown
                  _buildDropdownField('Tür', _selectedGenre, _genres, (String? value) {
                    if (value != null) {
                      setState(() {
                        _selectedGenre = value;
                      });
                    }
                  }),
                  const SizedBox(height: 16),
                  
                  // Difficulty dropdown
                  _buildDropdownField('Zorluk', _selectedDifficulty, _difficulties, (String? value) {
                    if (value != null) {
                      setState(() {
                        _selectedDifficulty = value;
                      });
                    }
                  }),
                  const SizedBox(height: 16),
                  
                  // Year dropdown
                  _buildDropdownField('Yıl', _selectedYear.toString(), _years.map((y) => y.toString()).toList(), (String? value) {
                    if (value != null) {
                      setState(() {
                        _selectedYear = int.parse(value);
                      });
                    }
                  }),
                  const SizedBox(height: 16),
                  
                  // Lyrics
                  _buildMultilineTextField(_lyricsController, 'Şarkı Sözleri (İngilizce)', Icons.lyrics),
                  const SizedBox(height: 16),
                  
                  // Translated Lyrics
                  _buildMultilineTextField(_translatedLyricsController, 'Çevrilmiş Şarkı Sözleri (Türkçe)', Icons.translate),
                  const SizedBox(height: 24),
                  
                  // Submit button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _addNewSong,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Şarkıyı Ekle',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pickAudioFile() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.audio,
        allowMultiple: false,
      );

      if (result != null) {
        setState(() {
          _selectedFilePath = result.files.single.path;
          _selectedFileName = result.files.single.name;
        });
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${_selectedFileName} seçildi'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Dosya seçme hatası oluştu'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Widget _buildTextField(TextEditingController controller, String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          hintText: label,
          hintStyle: const TextStyle(color: Colors.grey),
          prefixIcon: Icon(icon, color: Colors.grey),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildMultilineTextField(TextEditingController controller, String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        maxLines: 5,
        decoration: InputDecoration(
          hintText: label,
          hintStyle: const TextStyle(color: Colors.grey),
          prefixIcon: Icon(icon, color: Colors.grey),
          border: InputBorder.none,
          alignLabelWithHint: true,
        ),
      ),
    );
  }

  Widget _buildDropdownField(String label, String value, List<String> items, ValueChanged<String?> onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              items: items.map((String item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Text(item),
                );
              }).toList(),
              onChanged: onChanged,
              isExpanded: true,
              icon: const Icon(Icons.arrow_drop_down, color: Colors.green),
            ),
          ),
        ],
      ),
    );
  }

  void _addNewSong() {
    if (_titleController.text.isEmpty || 
        _artistController.text.isEmpty || 
        _lyricsController.text.isEmpty ||
        _translatedLyricsController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Lütfen tüm alanları doldurun'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    
    if (_selectedFilePath == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Lütfen bir şarkı dosyası seçin'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _songs.add({
        'title': _titleController.text,
        'artist': _artistController.text,
        'album': _albumController.text,
        'language': 'İngilizce',
        'difficulty': _selectedDifficulty,
        'vocabularyCount': 0, // Will be calculated based on lyrics
        'genre': _selectedGenre,
        'year': _selectedYear,
        'lyrics': _lyricsController.text,
        'translatedLyrics': _translatedLyricsController.text,
        'filePath': _selectedFilePath, // Store file path
      });
    });

    // Clear form fields
    _titleController.clear();
    _artistController.clear();
    _albumController.clear();
    _lyricsController.clear();
    _translatedLyricsController.clear();
    setState(() {
      _selectedGenre = 'Pop';
      _selectedDifficulty = 'Orta';
      _selectedYear = 2023;
      _selectedFilePath = null;
      _selectedFileName = null;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Şarkı başarıyla eklendi!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.2)!),
        ),
        child: Column(
          children: [
            Icon(icon, size: 30, color: color),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChartBar(String label, int value, Color color, int total) {
    double percentage = total > 0 ? value / total : 0;
    
    return Expanded(
      child: Column(
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: Container(
              width: 40,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  height: MediaQuery.of(context).size.height * 0.1 * percentage,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '$value',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGenreRow(String genre, int count, int total) {
    double percentage = total > 0 ? count / total * 100 : 0;
    
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                genre,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
              Text(
                '${count} şarkı (${percentage.toStringAsFixed(1)}%)',
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: percentage / 100,
              backgroundColor: Colors.grey[300],
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.pink),
              minHeight: 10,
            ),
          ),
        ],
      ),
    );
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty) {
      case 'Kolay':
        return Colors.green[100]!;
      case 'Orta':
        return Colors.orange[100]!;
      case 'Zor':
        return Colors.red[100]!;
      default:
        return Colors.grey[100]!;
    }
  }
}