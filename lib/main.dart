import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Business Quiz App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const QuizHomePage(),
    );
  }
}

class Question {
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  const Question({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
}

class QuizHomePage extends StatefulWidget {
  const QuizHomePage({super.key});

  @override
  State<QuizHomePage> createState() => _QuizHomePageState();
}

class _QuizHomePageState extends State<QuizHomePage> {
  int currentQuestionIndex = 0;
  int score = 0;
  int? selectedAnswer;
  bool hasAnswered = false;
  bool quizStarted = false;
  bool quizCompleted = false;

  static const int maxTime = 30;
  int timeLeft = maxTime;
  Timer? timer;

  final List<Question> questions = const [
    Question(
      question:
          'At "Manang Elsa\'s Sari-Sari Store" in Camarines Sur, which mobile app feature would be most helpful to reduce the "pa-utang" (credit) problem and track customer debts?',
      options: [
        'Debt tracker (with name, date, and balance)',
        'Queue number system for customer lines',
        'Appointment booking for services',
        'Delivery requests for distant customers',
      ],
      correctIndex: 0,
      explanation:
          'A debt tracker helps store owners monitor who owes money, when credit was given, and current balances - directly solving the credit tracking problem.',
    ),
    Question(
      question:
          'If the sari-sari store wants to know which items sell out quickly (e.g., noodles, cigarettes, soft drinks), which app feature is most appropriate?',
      options: [
        'Inventory alerts when stock is low',
        'Customer feedback form',
        'Loyalty points card',
        'Online chat support',
      ],
      correctIndex: 0,
      explanation:
          'Inventory alerts track stock levels and notify when items are running low, helping identify fast-moving products and prevent stockouts.',
    ),
    Question(
      question:
          'If many customers keep asking whether an item is available, which app feature would save the most time in responding?',
      options: [
        'Product availability list (updated daily)',
        'Appointment booking system',
        'Queue number system',
        'Event calendar',
      ],
      correctIndex: 0,
      explanation:
          'A real-time product availability list lets customers check stock themselves, reducing repetitive inquiries to the store owner.',
    ),
    Question(
      question:
          'What is the primary benefit of implementing a digital sales tracking system for a small retail store?',
      options: [
        'Better understanding of revenue patterns and best-selling items',
        'Faster internet connection',
        'Automatic product delivery',
        'Free advertising on social media',
      ],
      correctIndex: 0,
      explanation:
          'Digital sales tracking provides valuable data insights about revenue trends and popular products, enabling better business decisions.',
    ),
  ];

  void startTimer() {
    timer?.cancel();
    timeLeft = maxTime;
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      setState(() {
        timeLeft--;
        if (timeLeft <= 0) {
          timeLeft = 0;
          SystemSound.play(SystemSoundType.alert);
          hasAnswered = true;
          t.cancel();
        }
      });
    });
  }

  void startQuiz() {
    setState(() {
      quizStarted = true;
      currentQuestionIndex = 0;
      score = 0;
      selectedAnswer = null;
      hasAnswered = false;
      quizCompleted = false;
    });
    startTimer();
  }

  void selectAnswer(int index) {
    if (hasAnswered) return;
    SystemSound.play(SystemSoundType.click);

    setState(() {
      selectedAnswer = index;
      hasAnswered = true;
      timer?.cancel();
      if (index == questions[currentQuestionIndex].correctIndex) {
        score++;
      } else {
        SystemSound.play(SystemSoundType.alert);
      }
    });
  }

  void nextQuestion() {
    setState(() {
      if (currentQuestionIndex < questions.length - 1) {
        currentQuestionIndex++;
        selectedAnswer = null;
        hasAnswered = false;
        startTimer();
      } else {
        quizCompleted = true;
        timer?.cancel();
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!quizStarted) return _buildWelcome();
    if (quizCompleted) return _buildResult();
    return _buildQuiz();
  }

  Widget _buildWelcome() => Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF1976D2), Color(0xFF42A5F5), Color(0xFF64B5F6)],
            ),
          ),
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                    horizontal: 24.0, vertical: 20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.store,
                        size: 64,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Sari-Sari Store',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white70,
                        fontWeight: FontWeight.w300,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'BUSINESS QUIZ',
                      style: TextStyle(
                        fontSize: 36,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Test Your Knowledge',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    const SizedBox(height: 40),
                    Container(
                      padding: const EdgeInsets.all(20),
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.3),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        children: [
                          _buildInfoRow(
                            Icons.quiz,
                            '${questions.length} Questions',
                          ),
                          const SizedBox(height: 12),
                          _buildInfoRow(
                            Icons.timer,
                            '30 seconds per question',
                          ),
                          const SizedBox(height: 12),
                          _buildInfoRow(
                            Icons.emoji_events,
                            'Test your business knowledge',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),
                    ElevatedButton(
                      onPressed: startQuiz,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF1976D2),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 48,
                          vertical: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 8,
                      ),
                      child: const Text(
                        'START QUIZ',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: Colors.white70, size: 20),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            text,
            style: const TextStyle(color: Colors.white, fontSize: 15),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  Widget _buildQuiz() {
    final q = questions[currentQuestionIndex];
    final progress = (currentQuestionIndex + 1) / questions.length;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE3F2FD), Colors.white],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              LinearProgressIndicator(
                value: progress,
                backgroundColor: const Color(0xFFEEEEEE),
                valueColor: const AlwaysStoppedAnimation<Color>(
                  Color(0xFF1E88E5),
                ),
                minHeight: 5,
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Question ${currentQuestionIndex + 1}/${questions.length}',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF616161),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: timeLeft <= 10
                            ? const Color(0xFFFFEBEE)
                            : const Color(0xFFE3F2FD),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: timeLeft <= 10
                              ? const Color(0xFFEF9A9A)
                              : const Color(0xFF90CAF9),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.timer,
                            size: 18,
                            color: timeLeft <= 10 ? Colors.red : Colors.blue,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '$timeLeft',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: timeLeft <= 10 ? Colors.red : Colors.blue,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 12),
                      Text(
                        q.question,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          height: 1.4,
                          color: Color(0xFF212121),
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 28),
                      ...List.generate(
                        q.options.length,
                        (i) => Padding(
                          padding: const EdgeInsets.only(bottom: 12.0),
                          child: _buildOptionButton(i, q),
                        ),
                      ),
                      if (hasAnswered) ...[
                        const SizedBox(height: 20),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: selectedAnswer == q.correctIndex
                                ? const Color(0xFFE8F5E9)
                                : const Color(0xFFFFF3E0),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: selectedAnswer == q.correctIndex
                                  ? const Color(0xFFA5D6A7)
                                  : const Color(0xFFFFCC80),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    selectedAnswer == q.correctIndex
                                        ? Icons.check_circle
                                        : Icons.info_outline,
                                    color: selectedAnswer == q.correctIndex
                                        ? Colors.green
                                        : Colors.orange,
                                    size: 22,
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    selectedAnswer == q.correctIndex
                                        ? 'Correct!'
                                        : 'Explanation',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: selectedAnswer == q.correctIndex
                                          ? Colors.green
                                          : const Color(0xFFE65100),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Text(
                                q.explanation,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF424242),
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: nextQuestion,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1E88E5),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 2,
                          ),
                          child: Text(
                            currentQuestionIndex < questions.length - 1
                                ? 'NEXT QUESTION'
                                : 'VIEW RESULTS',
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOptionButton(int index, Question q) {
    Color? backgroundColor;
    Color? borderColor;
    Color? textColor;

    if (hasAnswered) {
      if (index == q.correctIndex) {
        backgroundColor = const Color(0xFFE8F5E9);
        borderColor = const Color(0xFF66BB6A);
        textColor = const Color(0xFF1B5E20);
      } else if (index == selectedAnswer) {
        backgroundColor = const Color(0xFFFFEBEE);
        borderColor = const Color(0xFFEF5350);
        textColor = const Color(0xFFB71C1C);
      } else {
        backgroundColor = const Color(0xFFF5F5F5);
        borderColor = const Color(0xFFE0E0E0);
        textColor = const Color(0xFF757575);
      }
    } else {
      backgroundColor = Colors.white;
      borderColor = const Color(0xFF90CAF9);
      textColor = const Color(0xFF424242);
    }

    return InkWell(
      onTap: () => selectAnswer(index),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor, width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.1),
              spreadRadius: 1,
              blurRadius: 3,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: hasAnswered && index == q.correctIndex
                    ? Colors.green
                    : hasAnswered && index == selectedAnswer
                        ? Colors.red
                        : const Color(0xFFBBDEFB),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  String.fromCharCode(65 + index),
                  style: TextStyle(
                    color: hasAnswered &&
                            (index == q.correctIndex || index == selectedAnswer)
                        ? Colors.white
                        : const Color(0xFF1565C0),
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                q.options[index],
                style: TextStyle(
                  fontSize: 14,
                  color: textColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            if (hasAnswered && index == q.correctIndex)
              const Icon(Icons.check_circle, color: Colors.green, size: 24),
            if (hasAnswered &&
                index == selectedAnswer &&
                index != q.correctIndex)
              const Icon(Icons.cancel, color: Colors.red, size: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildResult() {
    final percent = (score / questions.length * 100).round();
    String label;
    IconData icon;
    Color color;

    if (percent >= 80) {
      label = 'Excellent!';
      icon = Icons.emoji_events;
      color = const Color(0xFFFFB300);
    } else if (percent >= 60) {
      label = 'Great Job!';
      icon = Icons.thumb_up;
      color = Colors.green;
    } else if (percent >= 40) {
      label = 'Good Effort!';
      icon = Icons.sentiment_satisfied;
      color = Colors.blue;
    } else {
      label = 'Keep Practicing!';
      icon = Icons.school;
      color = Colors.orange;
    }

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.lerp(color, Colors.white, 0.75)!,
              Colors.white,
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      icon,
                      size: 80,
                      color: Color.lerp(color, Colors.black, 0.3),
                    ),
                  ),
                  const SizedBox(height: 32),
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Color.lerp(color, Colors.black, 0.3),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Your Score',
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xFF757575),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '$score/${questions.length}',
                    style: const TextStyle(
                      fontSize: 64,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '$percent%',
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF757575),
                    ),
                  ),
                  const SizedBox(height: 48),
                  ElevatedButton(
                    onPressed: () => setState(() => quizStarted = false),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color.lerp(color, Colors.black, 0.2),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 48,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 4,
                    ),
                    child: const Text(
                      'Try Again',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
