import 'package:flutter/material.dart';
import 'dart:math';

class SpeakingBotPage extends StatefulWidget {
  const SpeakingBotPage({super.key});

  @override
  State<SpeakingBotPage> createState() => _SpeakingBotPageState();
}

class _SpeakingBotPageState extends State<SpeakingBotPage> {
  bool _isRecording = false;
  double _pronunciationScore = 0.0;
  List<Map<String, dynamic>> _pronunciationFeedback = [];
  
  // Speaking bot conversation state
  List<Map<String, dynamic>> _messages = [
    {
      'sender': 'ai',
      'text': 'Hello! I\'m your Speaking Practice Bot. I\'m here to help you improve your English speaking skills. Tap the microphone to start practicing!',
      'timestamp': DateTime.now(),
    }
  ];
  TextEditingController _messageController = TextEditingController();
  
  // Educational tips for speaking practice
  List<String> _speakingTips = [
    'İpucu: Cümle kurarken "be" fiilini doğru kullanmayı unutmayın!',
    'İpucu: "Have got" ve "Has got" kullanımına dikkat edin!',
    'İpucu: Geçmiş zaman fiillerin sonuna "-ed" eklemeyi unutmayın!',
    'İpucu: "There is" ve "There are" kullanımını karıştırmayın!',
    'İpucu: Soru cümlelerinde fiili başa almayı unutmayın!',
    'İpucu: "Can" ve "Could" modal fiillerinin kullanımına dikkat edin!',
    'İpucu: "Present continuous" tense için "-ing" eki kullanmayı unutmayın!',
    'İpucu: "Will" ve "Going to" farkını öğrenin!',
    'İpucu: Konuşurken duraksamadan akıcı konuşmaya çalışın!',
    'İpucu: Telaffuzu düzeltmek için ayna karşısında pratik yapın!',
  ];
  int _currentTipIndex = 0;
  
  @override
  void initState() {
    super.initState();
    _messageController = TextEditingController();
    // Start cycling through tips
    _startTipCycle();
  }
  
  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }
  
  void _startTipCycle() {
    // Change tip every 10 seconds
    Future.delayed(const Duration(seconds: 10), () {
      if (mounted) {
        setState(() {
          _currentTipIndex = (_currentTipIndex + 1) % _speakingTips.length;
        });
        _startTipCycle();
      }
    });
  }

  void _toggleRecording() {
    setState(() {
      _isRecording = !_isRecording;
    });
    
    if (_isRecording) {
      // Start recording simulation
      _simulateRecording();
    }
  }

  Future<void> _simulateRecording() async {
    // Simulate recording for 3 seconds
    await Future.delayed(const Duration(seconds: 3));
    
    if (_isRecording) {
      // Stop recording and analyze
      _analyzePronunciation();
    }
  }

  void _analyzePronunciation() {
    setState(() {
      _isRecording = false;
      // Generate mock pronunciation score (0-100)
      _pronunciationScore = 70 + Random().nextDouble() * 30;
      
      // Generate mock feedback
      _pronunciationFeedback = _generateMockFeedback();
    });
    
    // Add AI feedback message
    setState(() {
      _messages.add({
        'sender': 'ai',
        'text': 'Great job! Your pronunciation score: ${_pronunciationScore.toStringAsFixed(1)}/100. ${_pronunciationFeedback.isNotEmpty ? _pronunciationFeedback.first['issue'] : "Keep practicing!"}',
        'timestamp': DateTime.now(),
      });
    });
  }

  List<Map<String, dynamic>> _generateMockFeedback() {
    List<String> issues = [
      'Th sesini S sesiyle karıştırıyorsunuz',
      '"The" kelimesini doğru vurgulamadınız',
      'Cümle sonundaki "?" işaretini daha net telaffuz etmelisiniz',
      'Genel akıcılık iyi ama bazı kelimelerde duraksamalar var',
      '"And" bağlacını doğru şekilde kullanmadınız',
      'Bitişik ünlülerde zorlanıyorsunuz',
    ];
    
    // Randomly select 1-3 issues
    int issueCount = Random().nextInt(3) + 1;
    List<String> selectedIssues = [];
    
    for (int i = 0; i < issueCount; i++) {
      int index = Random().nextInt(issues.length);
      selectedIssues.add(issues[index]);
    }
    
    return selectedIssues.map((issue) => {
      'issue': issue,
      'improvement': 'Bu sorunu düzeltmek için ayna karşısında yavaşça tekrar edin',
    }).toList();
  }
  
  void _sendMessage(String text) {
    if (text.trim().isEmpty) return;
    
    // Add user message
    setState(() {
      _messages.add({
        'sender': 'user',
        'text': text,
        'timestamp': DateTime.now(),
      });
      
      _messageController.clear();
      
      // Simulate AI response after a delay
      _simulateAIResponse(text);
    });
  }
  
  void _simulateAIResponse(String userMessage) async {
    // Simulate typing delay
    await Future.delayed(const Duration(seconds: 1));
    
    // Generate speaking practice response
    String aiResponse;
    String userMessageLower = userMessage.toLowerCase();
    
    // Topic-specific responses with speaking practice tips
    if (userMessageLower.contains('hello') || userMessageLower.contains('merhaba')) {
      aiResponse = 'Great! Now try introducing yourself. Say: "My name is [your name]. I\'m from [country]." Pronunciation Tip: Make sure to clearly pronounce the "H" in "Hello"!';
    } else if (userMessageLower.contains('name') || userMessageLower.contains('benim adım')) {
      aiResponse = 'Good introduction! Now tell me about your daily routine. Try: "I wake up at [time]. Then I [activity]." Grammar Tip: Use present simple for daily routines!';
    } else if (userMessageLower.contains('hobby') || userMessageLower.contains('hobiler')) {
      aiResponse = 'Interesting! Describe one hobby in detail. Use connecting words like "first", "then", "finally". Practice: Try to speak for 30 seconds without pausing!';
    } else {
      // Default speaking practice response
      List<String> responses = [
        'Excellent! Now try describing your last vacation. Use past tense verbs. Travel Vocabulary: went, visited, saw, enjoyed',
        'Great job! Practice talking about your favorite food. Describe taste and texture. Food Vocabulary: delicious, spicy, sweet, crunchy',
        'Well done! Tell me about your job. Use present simple and "work as", "responsible for". Work Vocabulary: office, colleague, meeting, project',
        'Good effort! Describe your family. Use "have got", "there are", family member names. Family Vocabulary: parents, siblings, cousin, uncle, aunt',
      ];
      aiResponse = responses[Random().nextInt(responses.length)];
    }
    
    setState(() {
      _messages.add({
        'sender': 'ai',
        'text': aiResponse,
        'timestamp': DateTime.now(),
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Speaking Bot'),
        backgroundColor: Colors.green,
        elevation: 4,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: () {
              setState(() {
                _pronunciationScore = 0.0;
                _pronunciationFeedback = [];
                _messages = [
                  {
                    'sender': 'ai',
                    'text': 'Hello! I\'m your Speaking Practice Bot. I\'m here to help you improve your English speaking skills. Tap the microphone to start practicing!',
                    'timestamp': DateTime.now(),
                  }
                ];
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Header section with introduction
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.green[50],
              border: Border(bottom: BorderSide(color: Colors.green[100]!)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Konuşma Pratiği',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'İngilizce konuşma becerilerinizi geliştirin',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          
          // Educational tip section with improved styling
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blue[50],
              border: Border(bottom: BorderSide(color: Colors.blue[100]!)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: Colors.blue,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.lightbulb,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    _speakingTips[_currentTipIndex],
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.blue,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // Pronunciation score display with improved styling
          if (_pronunciationScore > 0) ...[
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(bottom: BorderSide(color: Colors.grey[300]!)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Telaffuz Skoru',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        flex: 3,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: LinearProgressIndicator(
                            value: _pronunciationScore / 100,
                            backgroundColor: Colors.grey[300],
                            valueColor: AlwaysStoppedAnimation<Color>(
                              _pronunciationScore > 80 
                                  ? Colors.green 
                                  : _pronunciationScore > 60 
                                      ? Colors.orange 
                                      : Colors.red,
                            ),
                            minHeight: 12,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 1,
                        child: Text(
                          '${_pronunciationScore.toStringAsFixed(1)}/100',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: _pronunciationScore > 80 
                                ? Colors.green 
                                : _pronunciationScore > 60 
                                    ? Colors.orange 
                                    : Colors.red,
                          ),
                          textAlign: TextAlign.right,
                        ),
                      ),
                    ],
                  ),
                  
                  // Feedback section
                  if (_pronunciationFeedback.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey[300]!),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Geri Bildirim:',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _pronunciationFeedback.first['issue'],
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
          
          // Chat messages with improved styling
          Expanded(
            child: Container(
              color: Colors.grey[50],
              child: ListView.builder(
                reverse: true,
                padding: const EdgeInsets.all(16),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final message = _messages[_messages.length - 1 - index];
                  final isUser = message['sender'] == 'user';
                  
                  return Container(
                    margin: EdgeInsets.only(
                      bottom: 12,
                      left: isUser ? 40 : 0,
                      right: isUser ? 0 : 40,
                    ),
                    child: Row(
                      mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Avatar for AI messages
                        if (!isUser) ...[
                          Container(
                            width: 36,
                            height: 36,
                            decoration: const BoxDecoration(
                              color: Colors.green,
                              shape: BoxShape.circle,
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.mic,
                                size: 18,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                        ],
                        
                        // Message bubble
                        Flexible(
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: isUser ? Colors.blue[100] : Colors.white,
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                color: isUser ? Colors.blue[200]! : Colors.grey[300]!,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.1),
                                  spreadRadius: 1,
                                  blurRadius: 4,
                                  offset: const Offset(0, 1),
                                ),
                              ],
                            ),
                            child: Text(
                              message['text'],
                              style: TextStyle(
                                fontSize: 16,
                                color: isUser ? Colors.black87 : Colors.black87,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ),
                        
                        // Avatar for user messages
                        if (isUser) ...[
                          const SizedBox(width: 12),
                          Container(
                            width: 36,
                            height: 36,
                            decoration: const BoxDecoration(
                              color: Colors.blue,
                              shape: BoxShape.circle,
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.person,
                                size: 18,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
          
          // Recording and input section with improved styling
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.grey[300]!)),
            ),
            child: Column(
              children: [
                // Microphone button for speaking practice
                GestureDetector(
                  onTap: _toggleRecording,
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: _isRecording ? Colors.red : Colors.green,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: (_isRecording ? Colors.red : Colors.green).withOpacity(0.3),
                          spreadRadius: 3,
                          blurRadius: 10,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Icon(
                      _isRecording ? Icons.stop : Icons.mic,
                      color: Colors.white,
                      size: 40,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  _isRecording 
                      ? 'Dinleniyor... Şimdi konuşun!' 
                      : 'Konuşma pratiği yapmak için mikrofona dokunun',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: _isRecording ? Colors.red : Colors.grey[700],
                  ),
                ),
                
                const SizedBox(height: 20),
                
                // Text input for typing practice
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _messageController,
                          decoration: InputDecoration(
                            hintText: 'Yanıtınızı yazın veya mikrofona dokunun...',
                            hintStyle: TextStyle(color: Colors.grey[400]),
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(25),
                              borderSide: BorderSide(color: Colors.grey[300]!),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(25),
                              borderSide: BorderSide(color: Colors.grey[300]!),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(25),
                              borderSide: BorderSide(color: Colors.green, width: 2),
                            ),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                          ),
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.black87,
                          ),
                          onSubmitted: _sendMessage,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.green.withOpacity(0.3),
                              spreadRadius: 1,
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.send, color: Colors.white),
                          onPressed: () => _sendMessage(_messageController.text),
                          padding: EdgeInsets.zero,
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 12),
                
                // Quick tips
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.info_outline,
                      size: 16,
                      color: Colors.grey,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'İpucu: Konuşmak için mikrofonu kullanın, yazmak için metin kutusunu kullanın',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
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
}