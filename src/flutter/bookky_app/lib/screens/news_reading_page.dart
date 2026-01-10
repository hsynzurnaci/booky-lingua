import 'package:flutter/material.dart';
import 'package:amplify_flutter/amplify_flutter.dart';
import '../services/news_service.dart';

class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctAnswer;

  QuizQuestion({
    required this.question,
    required this.options,
    required this.correctAnswer,
  });
}

class QuizDialog extends StatefulWidget {
  final String title;
  final List<QuizQuestion> questions;
  final Function(int score, int total) onQuizCompleted;

  const QuizDialog({
    Key? key,
    required this.title,
    required this.questions,
    required this.onQuizCompleted,
  }) : super(key: key);

  @override
  _QuizDialogState createState() => _QuizDialogState();
}

class _QuizDialogState extends State<QuizDialog> {
  late List<int?> _selectedAnswers;
  int _currentQuestionIndex = 0;
  bool _quizCompleted = false;

  @override
  void initState() {
    super.initState();
    _selectedAnswers = List<int?>.filled(widget.questions.length, null);
  }

  @override
  Widget build(BuildContext context) {
    if (_quizCompleted) {
      int score = _selectedAnswers.asMap().entries.where((entry) {
        int index = entry.key;
        int? answer = entry.value;
        return answer == widget.questions[index].correctAnswer;
      }).length;

      widget.onQuizCompleted(score, widget.questions.length);

      return AlertDialog(
        title: const Text('Quiz Completed!'),
        content: Text('Your score: $score/${widget.questions.length}'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      );
    }

    QuizQuestion currentQuestion = widget.questions[_currentQuestionIndex];

    return AlertDialog(
      title: Text('${widget.title} (${_currentQuestionIndex + 1}/${widget.questions.length})'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              currentQuestion.question,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ...List.generate(
              currentQuestion.options.length,
              (index) => RadioListTile<int>(
                title: Text(currentQuestion.options[index]),
                value: index,
                groupValue: _selectedAnswers[_currentQuestionIndex],
                onChanged: (value) {
                  setState(() {
                    _selectedAnswers[_currentQuestionIndex] = value;
                  });
                },
              ),
            ),
          ],
        ),
      ),
      actions: [
        if (_currentQuestionIndex > 0)
          TextButton(
            onPressed: () {
              setState(() {
                _currentQuestionIndex--;
              });
            },
            child: const Text('Previous'),
          ),
        if (_currentQuestionIndex < widget.questions.length - 1)
          TextButton(
            onPressed: () {
              if (_selectedAnswers[_currentQuestionIndex] != null) {
                setState(() {
                  _currentQuestionIndex++;
                });
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please select an answer first')),
                );
              }
            },
            child: const Text('Next'),
          )
        else
          TextButton(
            onPressed: () {
              if (_selectedAnswers[_currentQuestionIndex] != null) {
                setState(() {
                  _quizCompleted = true;
                });
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please select an answer first')),
                );
              }
            },
            child: const Text('Submit'),
          ),
      ],
    );
  }
}

class NewsReadingPage extends StatefulWidget {
  const NewsReadingPage({super.key});

  @override
  State<NewsReadingPage> createState() => _NewsReadingPageState();
}

class _NewsReadingPageState extends State<NewsReadingPage> {
  final NewsService _newsService = NewsService();
  List<NewsArticle> _newsArticles = [];
  List<NewsArticle> _filteredArticles = [];
  bool _isLoading = true;
  
  int _selectedLevel = 0; // All levels by default
  String _selectedCategory = "All"; // All categories by default
  
  @override
  void initState() {
    super.initState();
    _loadNews();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('News Reading'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      body: Column(
        children: [
          // Level and category filters
          Container(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // Level filter
                Row(
                  children: [
                    const Text("Level: ", style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(width: 8),
                    FilterChip(
                      label: const Text("All"),
                      selected: _selectedLevel == 0,
                      onSelected: (bool selected) {
                        setState(() {
                          _selectedLevel = selected ? 0 : _selectedLevel;
                          _applyFilters();
                        });
                      },
                    ),
                    const SizedBox(width: 8),
                    FilterChip(
                      label: const Text("Easy"),
                      selected: _selectedLevel == 1,
                      onSelected: (bool selected) {
                        setState(() {
                          _selectedLevel = selected ? 1 : 0;
                          _applyFilters();
                        });
                      },
                    ),
                    const SizedBox(width: 8),
                    FilterChip(
                      label: const Text("Medium"),
                      selected: _selectedLevel == 2,
                      onSelected: (bool selected) {
                        setState(() {
                          _selectedLevel = selected ? 2 : 0;
                          _applyFilters();
                        });
                      },
                    ),
                    const SizedBox(width: 8),
                    FilterChip(
                      label: const Text("Hard"),
                      selected: _selectedLevel == 3,
                      onSelected: (bool selected) {
                        setState(() {
                          _selectedLevel = selected ? 3 : 0;
                          _applyFilters();
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Category filter
                Row(
                  children: [
                    const Text("Category: ", style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(width: 8),
                    FilterChip(
                      label: const Text("All"),
                      selected: _selectedCategory == "All",
                      onSelected: (bool selected) {
                        setState(() {
                          _selectedCategory = selected ? "All" : _selectedCategory;
                          _applyFilters();
                        });
                      },
                    ),
                    const SizedBox(width: 8),
                    FilterChip(
                      label: const Text("Business"),
                      selected: _selectedCategory == "Business",
                      onSelected: (bool selected) {
                        setState(() {
                          _selectedCategory = selected ? "Business" : "All";
                          _applyFilters();
                        });
                      },
                    ),
                    const SizedBox(width: 8),
                    FilterChip(
                      label: const Text("Technology"),
                      selected: _selectedCategory == "Technology",
                      onSelected: (bool selected) {
                        setState(() {
                          _selectedCategory = selected ? "Technology" : "All";
                          _applyFilters();
                        });
                      },
                    ),
                    const SizedBox(width: 8),
                    FilterChip(
                      label: const Text("Science"),
                      selected: _selectedCategory == "Science",
                      onSelected: (bool selected) {
                        setState(() {
                          _selectedCategory = selected ? "Science" : "All";
                          _applyFilters();
                        });
                      },
                    ),
                    const SizedBox(width: 8),
                    FilterChip(
                      label: const Text("Health"),
                      selected: _selectedCategory == "Health",
                      onSelected: (bool selected) {
                        setState(() {
                          _selectedCategory = selected ? "Health" : "All";
                          _applyFilters();
                        });
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          // Loading indicator
          if (_isLoading)
            const Expanded(
              child: Center(
                child: CircularProgressIndicator(),
              ),
            )
          else
            // News list
            Expanded(
              child: _filteredArticles.isEmpty
                ? const Center(
                    child: Text('No news articles found.'),
                  )
                : ListView.builder(
                    itemCount: _filteredArticles.length,
                    itemBuilder: (context, index) {
                      final article = _filteredArticles[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: ExpansionTile(
                          title: Text(
                            article.title,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Row(
                            children: [
                              Text(
                                "Level ${article.level} • ${article.category}",
                                style: TextStyle(
                                  color: _getLevelColor(article.level),
                                  fontSize: 12,
                                ),
                              ),
                              const Spacer(),
                              Text(
                                "${article.date.day}/${article.date.month}",
                                style: const TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (article.summary.isNotEmpty) ...[
                                    Text(
                                      "Summary:",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Theme.of(context).colorScheme.primary,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      article.summary,
                                      style: const TextStyle(fontSize: 16),
                                    ),
                                    const SizedBox(height: 16),
                                  ],
                                  Text(
                                    "Full Article:",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Theme.of(context).colorScheme.primary,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    article.content,
                                    style: const TextStyle(fontSize: 16),
                                  ),
                                  const SizedBox(height: 16),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      ElevatedButton.icon(
                                        onPressed: () {
                                          _speakText(article.content);
                                        },
                                        icon: const Icon(Icons.volume_up),
                                        label: const Text("Listen"),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Theme.of(context).colorScheme.primary,
                                          foregroundColor: Theme.of(context).colorScheme.onPrimary,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      OutlinedButton.icon(
                                        onPressed: () {
                                          _translateText(article.content);
                                        },
                                        icon: const Icon(Icons.translate),
                                        label: const Text("Translate"),
                                        style: OutlinedButton.styleFrom(
                                          side: BorderSide(color: Theme.of(context).colorScheme.primary),
                                          foregroundColor: Theme.of(context).colorScheme.primary,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      OutlinedButton.icon(
                                        onPressed: () {
                                          _showQuizForArticle(article);
                                        },
                                        icon: const Icon(Icons.quiz),
                                        label: const Text("Quiz"),
                                        style: OutlinedButton.styleFrom(
                                          side: BorderSide(color: Theme.of(context).colorScheme.primary),
                                          foregroundColor: Theme.of(context).colorScheme.primary,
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
      floatingActionButton: FloatingActionButton(
        onPressed: _loadNews,
        child: const Icon(Icons.refresh),
      ),
    );
  }

  Color _getLevelColor(int level) {
    switch (level) {
      case 1:
        return Colors.green;
      case 2:
        return Colors.orange;
      case 3:
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
  
  Future<void> _loadNews() async {
    setState(() {
      _isLoading = true;
    });
    
    // Determine which category to fetch based on user selection
    String category = _selectedCategory == "All" ? "general" : _selectedCategory.toLowerCase();
    
    final articles = await _newsService.fetchNewsArticles(
      category: category,
      level: _selectedLevel,
    );
    
    setState(() {
      _newsArticles = articles;
      _applyFilters();
      _isLoading = false;
    });
  }
  
  void _applyFilters() {
    List<NewsArticle> filtered = _newsArticles;
    
    // Filter by level if not 'All'
    if (_selectedLevel != 0) {
      filtered = filtered.where((article) => article.level == _selectedLevel).toList();
    }
    
    // Filter by category if not 'All'
    if (_selectedCategory != "All") {
      filtered = filtered.where((article) => 
        article.category.toLowerCase().contains(_selectedCategory.toLowerCase()) ||
        article.category.toLowerCase() == _selectedCategory.toLowerCase()
      ).toList();
    }
    
    setState(() {
      _filteredArticles = filtered;
    });
  }

  void _speakText(String text) {
    // Implement text-to-speech functionality using Amplify
    safePrint("Speaking text: $text");
    // This would use Amplify's text-to-speech functionality
  }

  void _translateText(String text) {
    // Implement translation functionality using Amplify
    safePrint("Translating text: $text");
    // This would use Amplify's translation functionality
  }

  void _showQuizForArticle(NewsArticle article) {
    // Extract keywords and create simple quiz questions based on the article
    List<String> sentences = article.content.split('.');
    
    // For simplicity, we'll create a basic quiz with 3 questions
    // In a real implementation, you'd use NLP to generate more meaningful questions
    List<QuizQuestion> questions = [];
    
    // Create a simple question about the article title
    questions.add(QuizQuestion(
      question: "What is the main topic of this article?",
      options: [article.title, "Politics", "Sports", "Entertainment"],
      correctAnswer: 0,
    ));
    
    // Create a question about the category
    questions.add(QuizQuestion(
      question: "Which category does this article belong to?",
      options: [article.category, "Technology", "Science", "Health"],
      correctAnswer: 0,
    ));
    
    // Create a question based on the first sentence
    if (sentences.isNotEmpty && sentences[0].trim().isNotEmpty) {
      questions.add(QuizQuestion(
        question: "What is mentioned in the first part of the article?",
        options: [sentences[0].trim(), "Something else", "Not mentioned", "None of the above"],
        correctAnswer: 0,
      ));
    }
    
    // Show the quiz dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return QuizDialog(
          title: "Reading Comprehension Quiz",
          questions: questions,
          onQuizCompleted: (int score, int total) {
            // Handle quiz completion
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Quiz completed! Score: $score/$total'),
                backgroundColor: Theme.of(context).colorScheme.primary,
              ),
            );
          },
        );
      },
    );
  }
}

class NewsArticle {
  final int id;
  final String title;
  final String content;
  final String summary;
  final int level; // 1: Beginner, 2: Intermediate, 3: Advanced
  final DateTime date;
  final String category;

  NewsArticle({
    required this.id,
    required this.title,
    required this.content,
    required this.summary,
    required this.level,
    required this.date,
    required this.category,
  });
}