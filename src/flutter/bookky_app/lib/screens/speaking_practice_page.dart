import 'package:flutter/material.dart';
import 'dart:math';

class SpeakingPracticePage extends StatefulWidget {
  const SpeakingPracticePage({super.key});

  @override
  State<SpeakingPracticePage> createState() => _SpeakingPracticePageState();
}

class _SpeakingPracticePageState extends State<SpeakingPracticePage> {
  // Chatbot conversation state
  List<Map<String, dynamic>> _chatMessages = [
    {
      'sender': 'ai',
      'text': 'Hello! Welcome to the English Conversation Practice.\n\nI\'m here to help you improve your speaking skills. You can ask me questions, tell me about your day, or practice common conversation topics.\n\nWhat would you like to talk about today?',
      'timestamp': DateTime.now(),
    }
  ];
  TextEditingController _messageController = TextEditingController();
  
  // Educational tips
  List<String> _educationalTips = [
    'İpucu: Cümle kurarken "be" fiilini doğru kullanmayı unutmayın!',
    'İpucu: "Have got" ve "Has got" kullanımına dikkat edin!',
    'İpucu: Geçmiş zaman fiillerin sonuna "-ed" eklemeyi unutmayın!',
    'İpucu: "There is" ve "There are" kullanımını karıştırmayın!',
    'İpucu: Soru cümlelerinde fiili başa almayı unutmayın!',
    'İpucu: "Can" ve "Could" modal fiillerinin kullanımına dikkat edin!',
    'İpucu: "Present continuous" tense için "-ing" eki kullanmayı unutmayın!',
    'İpucu: "Will" ve "Going to" farkını öğrenin!',
    'İpucu: "Some" ve "Any" kullanım kurallarını gözden geçirin!',
    'İpucu: "Much" ve "Many" sıfatlarını doğru kullanın!',
    'İpucu: Konuşurken duraksamadan akıcı konuşmaya çalışın!',
    'İpucu: Yeni öğrendiğiniz kelimeleri günlük konuşmalarınızda kullanın!',
    'İpucu: Dinlediğiniz İngilizce içerikleri taklit ederek konuşun!',
    'İpucu: Kendi kendinize İngilizce konuşma alıştırmaları yapın!',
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
          _currentTipIndex = (_currentTipIndex + 1) % _educationalTips.length;
        });
        _startTipCycle();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Konuşma Pratiği'),
        backgroundColor: Colors.green,
      ),
      body: _buildChatMode(),
    );
  }
  

  
  Widget _buildChatMode() {
    return Column(
      children: [
        // Chat header
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.green[50],
            border: Border(bottom: BorderSide(color: Colors.green[100]!)),
          ),
          child: const Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.green,
                child: Icon(Icons.android, color: Colors.white),
              ),
              SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'AI Konuşma Asistanı',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Text(
                    'Çevrimiçi • İngilizce Pratiği',
                    style: TextStyle(fontSize: 12, color: Colors.green),
                  ),
                ],
              ),
            ],
          ),
        ),
        
        // Educational tip
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          color: Colors.blue[50],
          child: Row(
            children: [
              const Icon(Icons.lightbulb, color: Colors.blue, size: 16),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _educationalTips[_currentTipIndex],
                  style: const TextStyle(fontSize: 12, color: Colors.blue),
                ),
              ),
            ],
          ),
        ),
        
        // Chat messages
        Expanded(
          child: ListView.builder(
            reverse: true,
            itemCount: _chatMessages.length,
            itemBuilder: (context, index) {
              final message = _chatMessages[_chatMessages.length - 1 - index];
              final isUser = message['sender'] == 'user';
              
              return Container(
                margin: EdgeInsets.fromLTRB(
                  isUser ? 60 : 16,
                  4,
                  isUser ? 16 : 60,
                  4,
                ),
                child: Row(
                  mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    if (!isUser)
                      const CircleAvatar(
                        radius: 16,
                        backgroundColor: Colors.green,
                        child: Icon(Icons.android, size: 16, color: Colors.white),
                      ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isUser ? Colors.blue[100] : Colors.grey[300],
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(isUser ? 16 : 0),
                            topRight: Radius.circular(isUser ? 0 : 16),
                            bottomLeft: const Radius.circular(16),
                            bottomRight: const Radius.circular(16),
                          ),
                        ),
                        child: Text(message['text']),
                      ),
                    ),
                    const SizedBox(width: 8),
                    if (isUser)
                      const CircleAvatar(
                        radius: 16,
                        backgroundColor: Colors.blue,
                        child: Icon(Icons.person, size: 16, color: Colors.white),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
        
        // Message input
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: Colors.grey[300]!)),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _messageController,
                  decoration: InputDecoration(
                    hintText: 'Mesajınızı yazın veya pratik sorusu sorun...',
                    filled: true,
                    fillColor: Colors.grey[100],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  ),
                  onSubmitted: _sendMessage,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                decoration: BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: const Icon(Icons.send, color: Colors.white),
                  onPressed: () => _sendMessage(_messageController.text),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
  
  void _sendMessage(String text) {
    if (text.trim().isEmpty) return;
    
    // Add user message
    setState(() {
      _chatMessages.add({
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
    
    // Generate enhanced AI response with educational feedback
    String aiResponse;
    String userMessageLower = userMessage.toLowerCase();
    
    // Enhanced greeting responses with pronunciation practice
    if (userMessageLower.contains('merhaba') || userMessageLower.contains('hello')) {
      aiResponse = 'Hello! Nice to meet you! How are you doing today? \\n\\n🗣️ Pronunciation Tip: Try saying "Hello" with a clear "H" sound - don\'t make it too soft. \\n\\n💬 Grammar Tip: In English, we say "How are you?" instead of "How do you do?" when greeting someone informally.\\n\\n🎯 Practice: Can you tell me your name and where you\'re from?';
    } else if (userMessageLower.contains('nasılsın') || userMessageLower.contains('how are you')) {
      aiResponse = 'I\'m doing great, thank you for asking! I\'m here to help you practice English. How can I assist you today? \\n\\n📚 Vocabulary Tip: Other ways to ask about wellbeing include:\\n• "How\'s it going?"\\n• "How\'s everything?"\\n• "How have you been?"\\n\\n🎯 Practice: Try responding with "I\'m fine, thanks. How about you?"';
    } 
    // Enhanced introductions with sentence structure practice
    else if (userMessageLower.contains('benim adım') || userMessageLower.contains('my name is') || userMessageLower.contains('i am')) {
      aiResponse = 'Nice to meet you! Tell me, where are you from? \\n\\n📘 Grammar Tip: When introducing yourself, you can also say:\\n• "My name\'s..." (short form)\\n• "I\'m from..." (for origin)\\n• "I live in..." (for current location)\\n\\n🎯 Practice: Can you tell me your name, where you\'re from, and what you do? Try using a full sentence!';
    } else if (userMessageLower.contains('nerelisin') || userMessageLower.contains('where are you from')) {
      aiResponse = 'I\'m from the digital world, but I\'m here to help you learn English! What country are you from? \\n\\n🌍 Cultural Tip: You can also ask:\\n• "What\'s your nationality?"\\n• "Which country are you from?"\\n• "Whereabouts in [country] are you from?"\\n\\n🎯 Practice: Tell me about your hometown. Is it big or small? What\'s the weather like there?';
    }
    // Hobbies and interests with vocabulary expansion
    else if (userMessageLower.contains('hobilerin') || userMessageLower.contains('hobbies') || userMessageLower.contains('like to')) {
      aiResponse = 'That sounds interesting! I enjoy helping people learn languages. What do you like to do in your free time? \\n\\n🎭 Grammar Tip: Use "like + -ing" for hobbies (e.g., "I like reading") and "like + to + verb" for specific occasions (e.g., "I like to read before bed").\\n\\n🌟 Vocabulary Expansion: Instead of just "like", try:\\n• "I enjoy..." (more formal)\\n• "I love..." (strong preference)\\n• "I\'m interested in..." (academic interest)\\n\\n🎯 Practice: Describe one of your hobbies in detail. When do you do it? Why do you enjoy it?';
    }
    // Weather with descriptive language
    else if (userMessageLower.contains('hava') || userMessageLower.contains('weather')) {
      aiResponse = 'The weather is lovely today! Perfect for practicing English outdoors. Do you like talking about the weather? \\n\\n🌤️ Vocabulary Tip: Common weather expressions:\\n• "It\'s sunny/rainy/cloudy"\\n• "What\'s the weather like?"\\n• "The temperature is..."\\n• "It\'s freezing/hot/warm/cool"\\n\\n🎯 Practice: Describe the weather in your city right now. How does it affect your daily routine?';
    }
    // Learning motivation with study strategies
    else if (userMessageLower.contains('öğren') || userMessageLower.contains('learn') || userMessageLower.contains('study')) {
      aiResponse = 'Learning English is a wonderful decision! Daily practice makes a big difference. What aspect of English would you like to focus on? \\n\\n📈 Study Tip: Effective learning strategies:\\n• Set small daily goals (5 new words/day)\\n• Practice speaking for 10 minutes daily\\n• Listen to English podcasts/music\\n• Write a daily journal in English\\n\\n🎯 Practice: Tell me one thing you learned recently. How did you learn it?';
    }
    // Work/Career with professional vocabulary
    else if (userMessageLower.contains('iş') || userMessageLower.contains('work') || userMessageLower.contains('job')) {
      aiResponse = 'Interesting! Work is an important part of life. What do you do for work? Can you tell me more about your job? \\n\\n💼 Professional Vocabulary:\\n• "I work as a..." (job title)\\n• "I\'m responsible for..." (duties)\\n• "I work in the... department" (department)\\n• "My workplace is..." (location/environment)\\n\\n📘 Grammar Tip: Use present simple for permanent jobs ("I work as...") and present continuous for temporary actions ("I\'m working on...").\\n\\n🎯 Practice: Describe your typical workday. What do you enjoy most about your job?';
    }
    // Food with sensory language
    else if (userMessageLower.contains('yemek') || userMessageLower.contains('food') || userMessageLower.contains('eat')) {
      aiResponse = 'Food is delicious! What\'s your favorite food? I\'d love to hear about traditional dishes from your country. \\n\\n🍽️ Descriptive Language for Food:\\n• Taste: sweet, salty, spicy, sour, bitter\\n• Texture: crispy, creamy, chewy, tender\\n• Temperature: hot, warm, cold, room temperature\\n\\n📘 Vocabulary Tip: Use "like" for general preference ("I like pizza") and "love" for strong preference ("I love chocolate").\\n\\n🎯 Practice: Describe your favorite meal. What ingredients are in it? How is it prepared?';
    }
    // Travel with past experiences
    else if (userMessageLower.contains('seyahat') || userMessageLower.contains('travel') || userMessageLower.contains('visit')) {
      aiResponse = 'Traveling is amazing! Have you traveled anywhere recently? What\'s the most beautiful place you\'ve visited? \\n\\n🗺️ Travel Vocabulary:\\n• "I\'ve been to..." (experience)\\n• "I went to..." (specific time)\\n• "I\'d like to visit..." (future plans)\\n• "The highlight was..." (best part)\\n\\n📘 Grammar Tip: Use present perfect for travel experiences ("I\'ve been to Paris") and past simple for specific times ("I went to Paris last year").\\n\\n🎯 Practice: Tell me about a memorable trip. Where did you go? What did you see? Would you recommend it?';
    }
    // Education with academic language
    else if (userMessageLower.contains('eğitim') || userMessageLower.contains('education') || userMessageLower.contains('school')) {
      aiResponse = 'Education is very important! Are you a student? What subject do you enjoy the most? \\n\\n🎓 Academic Vocabulary:\\n• "I\'m studying..." (current studies)\\n• "I majored in..." (university major)\\n• "My favorite subject is..." (preference)\\n• "I graduated from..." (completed studies)\\n\\n📘 Vocabulary Tip: School subjects include math, science, history, literature, art, and physical education (PE).\\n\\n🎯 Practice: Describe your educational journey. What inspired you to study what you did?';
    }
    // Family with relationship vocabulary
    else if (userMessageLower.contains('aile') || userMessageLower.contains('family')) {
      aiResponse = 'Family is wonderful! Tell me about your family. How many siblings do you have? \\n\\n👨‍👩‍👧‍👦 Family Relationship Terms:\\n• Immediate family: parents, siblings, spouse, children\\n• Extended family: grandparents, cousins, aunts, uncles\\n• Descriptions: close-knit, supportive, large, small\\n\\n📘 Grammar Tip: Use "have got" to talk about possession ("I\'ve got two brothers") and family relationships ("She\'s got a sister").\\n\\n🎯 Practice: Describe your family. What are they like? What do you enjoy doing together?';
    }
    // Help with learning strategies
    else if (userMessageLower.contains('yardım') || userMessageLower.contains('help')) {
      aiResponse = 'I\'m here to help! We can practice conversations, grammar, or vocabulary. What would you like to work on? Learning Strategies: Practice speaking daily, even if alone. Record yourself to identify improvement areas. Focus on one grammar rule at a time. Learn phrases, not just individual words. Study tip: Try practicing one topic at a time and review regularly for better retention. Practice: Ask me a specific question about something you\'re struggling with in English.';
    }
    // Questions about likes/preferences with nuanced expressions
    else if (userMessageLower.contains('seviyor musun') || userMessageLower.contains('do you like')) {
      aiResponse = 'As an AI, I don\'t have personal feelings, but I enjoy helping people learn English! What do you like to do? Expressing Preferences: "I like..." (general), "I love..." (strong), "I enjoy..." (activities), "I prefer..." (choices), "I\'m fond of..." (formal). Grammar tip: To ask about preferences, use "Do you like...?" for general habits and "Would you like...?" for offers ("Would you like some coffee?"). Practice: Compare two things you like. For example, "I like tea, but I prefer coffee."';
    }
    // Time expressions with scheduling language
    else if (userMessageLower.contains('zaman') || userMessageLower.contains('time')) {
      aiResponse = 'Time expressions are very useful in English! You can say "in the morning/afternoon/evening", "at night", or "on weekends". \\n\\n⏰ Time Vocabulary:\\n• Frequency: always, usually, often, sometimes, rarely, never\\n• Specific times: at 3 o\'clock, by noon, until midnight\\n• Durations: for two hours, during the meeting, since morning\\n\\n📘 Grammar tip: Use "in" for months/seasons (in June), "on" for days/dates (on Monday), and "at" for specific times (at 3 o\'clock).\\n\\n🎯 Practice: Tell me about your daily schedule. When do you wake up? What do you do throughout the day?';
    }
    // Default responses with varied practice suggestions
    else {
      List<String> responses = [
        'That\'s interesting! Could you tell me more about that? Vocabulary Builder: Try using more descriptive adjectives in your next sentence! Practice: Expand on your idea with 2-3 more sentences. Include details about why, when, or how. Grammar Focus: Try using a complex sentence with "because", "although", or "when".',
        'I understand. What else would you like to talk about? Grammar Tip: Remember to use question words (who, what, where, when, why, how) to start questions. Practice: Ask me three questions about a topic you\'re curious about. Try using different question words. Pronunciation Focus: Practice the "th" sound in "think", "this", and "that".',
        'Great point! Can you give me another example? Pronunciation Practice: Try saying longer sentences slowly and clearly. Practice: Give me two more examples related to what you just said. Try to use different vocabulary. Grammar Challenge: Use a conjunction (and, but, or, so) to connect your ideas.',
        'Thank you for sharing. How else can I help you practice English? Conversation Starter: Try asking follow-up questions like "Why do you think that?" or "How did that happen?" Practice: Share something that happened to you recently. Include when, where, and who was involved. Vocabulary Building: Replace simple words with more advanced synonyms.',
        'Interesting perspective! Have you had similar experiences? Language Tip: Use connecting words like "because", "although", and "however" to make your sentences more complex. Practice: Compare your experience to something else. Use "similar to", "different from", or "the same as". Fluency Focus: Try to speak for 30 seconds straight about your experience without stopping.',
        'Wow, that sounds exciting! Tell me more! Vocabulary Expansion: Try replacing common words with more specific synonyms. Practice: Describe the situation in more detail. Include sensory details (what you saw, heard, felt). Grammar Practice: Use at least one past tense verb, one adjective, and one adverb in your response.',
        'I see. What do you think about this topic? Grammar Focus: Practice using different verb tenses to express past, present, and future actions. Speaking Practice: Try expressing your opinions using phrases like "In my opinion" or "I believe that". Challenge: Use a modal verb (can, could, should, would, might) in your response.',
        'That\'s a good question. What\'s your opinion? Speaking Practice: Try expressing your opinions using phrases like "In my opinion" or "I believe that". Practice: Give reasons for your opinion. Use "because", "since", or "due to" to explain why. Grammar Review: Check your sentence structure - subject, verb, object order.',
        'I\'d like to know more. Can you explain further? Fluency Builder: Try using linking words like "firstly", "secondly", and "finally" to organize your thoughts. Practice: Explain your idea step by step. Start with "Firstly", then "Secondly", and end with "Finally". Vocabulary Challenge: Use at least three new words you\'ve learned recently.',
        'Fascinating! How did that happen? Expression Bank: Learn common English expressions and idioms to sound more natural. Practice: Narrate the story chronologically. Use "First", "Then", "After that", and "Finally". Pronunciation Focus: Practice the "-ed" ending sounds (/t/, /d/, /ɪd/) in past tense verbs.',
        'That\'s a great observation! Can you elaborate? Grammar Focus: Try using conditional sentences (If..., would..., could...) Practice: Explain the situation and then imagine an alternative. Use "If..." to start. Fluency Tip: Don\'t worry about perfection - focus on communicating your ideas clearly.',
        'I\'m curious about that. What led to that situation? Question Practice: Ask yourself "What?", "Why?", "How?", and "When?" about the situation. Speaking Challenge: Describe the event as if you were a reporter covering the story. Vocabulary Builder: Use action verbs to make your description more vivid.',
      ];
      aiResponse = responses[Random().nextInt(responses.length)];
    }
    
    setState(() {
      _chatMessages.add({
        'sender': 'ai',
        'text': aiResponse,
        'timestamp': DateTime.now(),
      });
    });
  }
}