import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Image Spelling Match',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple),
        useMaterial3: true,
      ),
      home: const SpellingGamePage(),
    );
  }
}

class SpellingGamePage extends StatefulWidget {
  const SpellingGamePage({super.key});

  @override
  State<SpellingGamePage> createState() => _SpellingGamePageState();
}

class _SpellingGamePageState extends State<SpellingGamePage> {
  int score = 0;
  int currentQuestionIndex = 0;
  String? selectedAnswer;
  bool showResult = false;

  // Simple word list with emoji representations
  final List<Map<String, dynamic>> words = [
    {
      'emoji': '🐱',
      'word': 'CAT',
      'options': ['CAT', 'DOG', 'BAT', 'HAT'],
    },
    {
      'emoji': '🐶',
      'word': 'DOG',
      'options': ['LOG', 'DOG', 'FOG', 'HOG'],
    },
    {
      'emoji': '🌞',
      'word': 'SUN',
      'options': ['FUN', 'RUN', 'SUN', 'BUN'],
    },
    {
      'emoji': '🏠',
      'word': 'HOME',
      'options': ['COME', 'HOME', 'DOME', 'SOME'],
    },
    {
      'emoji': '🍎',
      'word': 'APPLE',
      'options': ['APPLE', 'GRAPE', 'LEMON', 'PEACH'],
    },
    {
      'emoji': '🚗',
      'word': 'CAR',
      'options': ['BAR', 'FAR', 'CAR', 'TAR'],
    },
    {
      'emoji': '🌳',
      'word': 'TREE',
      'options': ['FREE', 'TREE', 'KNEE', 'FLEE'],
    },
    {
      'emoji': '📚',
      'word': 'BOOK',
      'options': ['LOOK', 'COOK', 'BOOK', 'TOOK'],
    },
    {
      'emoji': '🌸',
      'word': 'FLOWER',
      'options': ['TOWER', 'POWER', 'FLOWER', 'SHOWER'],
    },
    {
      'emoji': '⭐',
      'word': 'STAR',
      'options': ['STAR', 'SCAR', 'CHAR', 'SPAR'],
    },
  ];

  @override
  void initState() {
    super.initState();
    // Shuffle the word options for variety
    for (var word in words) {
      (word['options'] as List<String>).shuffle();
    }
  }

  void checkAnswer(String answer) {
    setState(() {
      selectedAnswer = answer;
      showResult = true;
    });

    if (answer == words[currentQuestionIndex]['word']) {
      setState(() => score++);
    }

    // Auto advance to next question after 2 seconds
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        nextQuestion();
      }
    });
  }

  void nextQuestion() {
    setState(() {
      currentQuestionIndex = (currentQuestionIndex + 1) % words.length;
      selectedAnswer = null;
      showResult = false;
    });
  }

  void resetGame() {
    setState(() {
      score = 0;
      currentQuestionIndex = 0;
      selectedAnswer = null;
      showResult = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentWord = words[currentQuestionIndex];
    
    return Scaffold(
      backgroundColor: Colors.purple.shade50,
      appBar: AppBar(
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.spellcheck, size: 28, color: Colors.white),
            SizedBox(width: 8),
            Text(
              'Spelling Match',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ],
        ),
        backgroundColor: Colors.purple,
        centerTitle: true,
        elevation: 0,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 20),
                const SizedBox(width: 4),
                Text(
                  '$score/${words.length}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.purple,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Progress indicator
          Container(
            margin: const EdgeInsets.all(16),
            child: LinearProgressIndicator(
              value: (currentQuestionIndex + 1) / words.length,
              backgroundColor: Colors.grey.shade300,
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.purple),
              minHeight: 6,
            ),
          ),

          // Question counter
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Question ${currentQuestionIndex + 1} of ${words.length}',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.purple.shade700,
                  ),
                ),
                TextButton.icon(
                  onPressed: resetGame,
                  icon: const Icon(Icons.refresh, size: 20),
                  label: const Text('Reset'),
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.purple,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Main game area
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.purple.withOpacity(0.1),
                    spreadRadius: 2,
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Image display (emoji)
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: Colors.purple.shade50,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.purple.shade200,
                        width: 3,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        currentWord['emoji'],
                        style: const TextStyle(fontSize: 60),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  const Text(
                    'What is this?',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.purple,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Answer options
                  GridView.builder(
                    shrinkWrap: true,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 2.5,
                    ),
                    itemCount: 4,
                    itemBuilder: (context, index) {
                      final option = currentWord['options'][index] as String;
                      final isSelected = selectedAnswer == option;
                      final isCorrect = option == currentWord['word'];
                      
                      Color buttonColor = Colors.grey.shade100;
                      Color textColor = Colors.black;
                      Color borderColor = Colors.purple.shade200;
                      
                      if (showResult && isSelected) {
                        if (isCorrect) {
                          buttonColor = Colors.green;
                          textColor = Colors.white;
                          borderColor = Colors.green;
                        } else {
                          buttonColor = Colors.red;
                          textColor = Colors.white;
                          borderColor = Colors.red;
                        }
                      } else if (showResult && isCorrect) {
                        buttonColor = Colors.green;
                        textColor = Colors.white;
                        borderColor = Colors.green;
                      }

                      return Material(
                        color: buttonColor,
                        borderRadius: BorderRadius.circular(12),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: showResult ? null : () => checkAnswer(option),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: borderColor, width: 2),
                            ),
                            child: Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    option,
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: textColor,
                                    ),
                                  ),
                                  if (showResult && isSelected) ...[
                                    const SizedBox(width: 8),
                                    Icon(
                                      isCorrect ? Icons.check_circle : Icons.cancel,
                                      color: Colors.white,
                                      size: 20,
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),

                  if (showResult) ...[
                    const SizedBox(height: 30),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: selectedAnswer == currentWord['word']
                            ? Colors.green.withOpacity(0.1)
                            : Colors.red.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            selectedAnswer == currentWord['word']
                                ? Icons.celebration
                                : Icons.lightbulb_outline,
                            color: selectedAnswer == currentWord['word']
                                ? Colors.green
                                : Colors.orange,
                            size: 28,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            selectedAnswer == currentWord['word']
                                ? 'Excellent! 🎉'
                                : 'It\'s ${currentWord['word']}! �',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: selectedAnswer == currentWord['word']
                                  ? Colors.green
                                  : Colors.orange,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
