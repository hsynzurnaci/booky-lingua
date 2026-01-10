import 'dart:convert';
import 'package:http/http.dart' as http;
import '../screens/news_reading_page.dart';

class NewsService {
  // Using NewsAPI - you'll need to register for a free API key at https://newsapi.org/
  static const String _apiKey = 'YOUR_NEWS_API_KEY_HERE'; // Replace with actual API key
  static const String _baseUrl = 'https://newsapi.org/v2';
  
  // Using a free API that doesn't require an API key - NewsAPI.org free tier
  static const String _freeBaseUrl = 'https://newsapi.org/v2';
  static const String _freeApiKey = 'd4479ea4549040429378f0cea08c5d9a'; // Free tier API key
  
  Future<List<NewsArticle>> fetchNewsArticles({String category = 'general', int level = 0}) async {
    try {
      // Using the free News API
      final String url = '$_freeBaseUrl/top-headlines?'
          'apiKey=$_freeApiKey'
          '&category=$category'
          '&language=en'
          '&pageSize=20';
      
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
        },
      );
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> articles = data['articles'] ?? [];
        
        List<NewsArticle> result = [];
        
        for (var article in articles) {
          String content = article['content'] ?? article['description'] ?? '';
          String title = article['title'] ?? 'Untitled';
          String summary = article['description'] ?? '';
          String source = article['source']['name'] ?? 'General';
          
          // Create articles for different levels
          if (level == 0 || level == 1) {
            // Beginner level: Simplified version
            String simplifiedContent = _simplifyContent(content, 1);
            String simplifiedSummary = _simplifyContent(summary, 1);
            result.add(NewsArticle(
              id: article['url'].hashCode + 1,
              title: title,
              content: simplifiedContent,
              summary: simplifiedSummary,
              level: 1, // Beginner
              date: DateTime.parse(article['publishedAt'] ?? DateTime.now().toIso8601String()),
              category: source,
            ));
          }
          
          if (level == 0 || level == 2) {
            // Intermediate level: Moderately simplified
            String intermediateContent = _simplifyContent(content, 2);
            String intermediateSummary = _simplifyContent(summary, 2);
            result.add(NewsArticle(
              id: article['url'].hashCode + 2,
              title: title,
              content: intermediateContent,
              summary: intermediateSummary,
              level: 2, // Intermediate
              date: DateTime.parse(article['publishedAt'] ?? DateTime.now().toIso8601String()),
              category: source,
            ));
          }
          
          if (level == 0 || level == 3) {
            // Advanced level: Original content
            result.add(NewsArticle(
              id: article['url'].hashCode + 3,
              title: title,
              content: content,
              summary: summary,
              level: 3, // Advanced
              date: DateTime.parse(article['publishedAt'] ?? DateTime.now().toIso8601String()),
              category: source,
            ));
          }
        }
        
        return result;
      } else {
        // If the API call fails, return sample articles
        return _getSampleArticles(level);
      }
    } catch (e) {
      print('Error fetching news: $e');
      // Return sample articles if API fails
      return _getSampleArticles(level);
    }
  }
  
  // Method to simplify content based on level
  String _simplifyContent(String content, int level) {
    if (content.isEmpty) return content;
    
    // For level 1 (beginner), simplify the content
    if (level == 1) {
      // Break complex sentences, use simpler words
      content = _simplifySentences(content);
      content = _simplifyVocabulary(content);
      
      // Limit length for beginners
      List<String> words = content.split(' ');
      if (words.length > 50) { // Limit to 50 words for beginners
        return words.take(50).join(' ') + '...';
      }
    } else if (level == 2) {
      // For level 2 (intermediate), moderate simplification
      content = _simplifySentences(content);
      
      // Limit length for intermediate
      List<String> words = content.split(' ');
      if (words.length > 100) { // Limit to 100 words for intermediate
        return words.take(100).join(' ') + '...';
      }
    }
    // For level 3 (advanced), return original content
    
    return content;
  }
  
  // Simplify complex sentences
  String _simplifySentences(String content) {
    // This is a simplified approach - in a real implementation, 
    // you might use NLP libraries to break down complex sentences
    return content.replaceAll('.', '. ')
                  .replaceAll(RegExp(r'\s+'), ' ')
                  .trim();
  }
  
  // Simplify complex vocabulary
  String _simplifyVocabulary(String content) {
    // Replace complex words with simpler alternatives
    Map<String, String> simpleWords = {
      'utilize': 'use',
      'implement': 'use',
      'facilitate': 'help',
      'obtain': 'get',
      'acquire': 'get',
      'significant': 'important',
      'substantial': 'large',
      'numerous': 'many',
      'various': 'different',
      'subsequent': 'next',
      'previous': 'earlier',
      'initial': 'first',
      'primary': 'main',
      'secondary': 'second',
      'commence': 'start',
      'terminate': 'end',
      'assist': 'help',
      'require': 'need',
      'despite': 'even though',
      'nevertheless': 'however',
      'moreover': 'also',
      'furthermore': 'also',
      'therefore': 'so',
      'consequently': 'so',
      'approximately': 'about',
      'demonstrate': 'show',
      'indicate': 'show',
      'establish': 'set up',
      'achieve': 'reach',
      'attain': 'reach',
      'examine': 'look at',
      'investigate': 'look into',
      'analyze': 'study',
      'evaluate': 'assess',
      'consider': 'think about',
      'address': 'deal with',
      'resolve': 'solve',
      'implement': 'carry out',
      'execute': 'carry out',
      'conduct': 'do',
      'perform': 'do',
      'execute': 'do',
      'initiate': 'start',
      'conclude': 'end',
      'terminate': 'end',
      'cease': 'stop',
      'halt': 'stop',
      'commence': 'start',
      'begin': 'start',
      'undertake': 'do',
      'pursue': 'follow',
      'endeavor': 'try',
      'strive': 'try',
      'attempt': 'try',
      'endeavor': 'try',
      'endeavour': 'try',
    };
    
    String result = content;
    simpleWords.forEach((complex, simple) {
      result = result.replaceAll(RegExp(r'\b$complex\b', caseSensitive: false), simple);
    });
    
    return result;
  }
  
  // Alternative method using NewsAPI (requires registration for API key)
  Future<List<NewsArticle>> fetchNewsFromNewsAPI({String category = 'general', int level = 0}) async {
    try {
      final String url = '\$_baseUrl/top-headlines?'
          'apiKey=\$_apiKey'
          '&category=\$category'
          '&language=en'
          '&pageSize=20';
      
      final response = await http.get(Uri.parse(url));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> articles = data['articles'] ?? [];
        
        return articles.map((article) {
          String content = article['content'] ?? article['description'] ?? '';
          String title = article['title'] ?? 'Untitled';
          String summary = article['description'] ?? '';
          String source = article['source']['name'] ?? 'Unknown';
          
          int articleLevel = _determineLevel(content);
          
          if (level != 0 && articleLevel != level) {
            return null;
          }
          
          return NewsArticle(
            id: article['url'].hashCode,
            title: title,
            content: content,
            summary: summary,
            level: articleLevel,
            date: DateTime.parse(article['publishedAt'] ?? DateTime.now().toIso8601String()),
            category: source,
          );
        }).where((article) => article != null).cast<NewsArticle>().toList();
      } else {
        return _getSampleArticles(level);
      }
    } catch (e) {
      print('Error fetching news from NewsAPI: \$e');
      return _getSampleArticles(level);
    }
  }
  
  // Method to determine difficulty level based on content
  int _determineLevel(String content) {
    if (content.isEmpty) return 1;
    
    // Simplified level determination based on content length and complexity
    // In a real implementation, you might use more sophisticated text analysis
    double avgWordLength = 0;
    List<String> words = content.split(' ').where((word) => word.isNotEmpty).toList();
    
    if (words.isNotEmpty) {
      avgWordLength = words.fold(0, (sum, word) => sum + word.length) / words.length;
    }
    
    // This is a simplified approach - in reality, you'd want more sophisticated analysis
    if (avgWordLength < 4.5 && content.length < 200) {
      return 1; // Beginner
    } else if (avgWordLength < 5.5 && content.length < 500) {
      return 2; // Intermediate
    } else {
      return 3; // Advanced
    }
  }
  
  // Return sample articles when API fails or for testing
  List<NewsArticle> _getSampleArticles(int requestedLevel) {
    List<NewsArticle> allArticles = [
      NewsArticle(
        id: 1,
        title: "Global Climate Summit Reaches Historic Agreement",
        content: "World leaders have reached a historic agreement at the global climate summit. The agreement includes new targets for reducing carbon emissions by 2030. Countries have committed to transitioning to renewable energy sources and investing in green technology. The agreement also includes funding for developing nations to help them adapt to climate change.",
        summary: "World leaders agree on new climate targets",
        level: 1, // Beginner
        date: DateTime.now().subtract(const Duration(days: 1)),
        category: "Environment",
      ),
      NewsArticle(
        id: 2,
        title: "New Technology Breakthrough in Quantum Computing",
        content: "Scientists have announced a major breakthrough in quantum computing technology. The new quantum processor can perform calculations at speeds previously thought impossible. This advancement could revolutionize fields such as medicine, finance, and artificial intelligence. Researchers believe this could lead to significant improvements in drug discovery and complex problem solving.",
        summary: "Quantum computing achieves new milestone",
        level: 2, // Intermediate
        date: DateTime.now().subtract(const Duration(days: 2)),
        category: "Technology",
      ),
      NewsArticle(
        id: 3,
        title: "International Trade Agreement Negotiations Continue",
        content: "Negotiations for the international trade agreement are continuing after several months of discussions. The agreement aims to reduce tariffs between participating countries and promote economic cooperation. Key issues being discussed include intellectual property rights, environmental standards, and labor protections. The agreement could affect millions of jobs worldwide.",
        summary: "Trade agreement negotiations ongoing",
        level: 3, // Advanced
        date: DateTime.now().subtract(const Duration(days: 3)),
        category: "Economy",
      ),
    ];
    
    if (requestedLevel == 0) {
      return allArticles;
    } else {
      return allArticles.where((article) => article.level == requestedLevel).toList();
    }
  }
}