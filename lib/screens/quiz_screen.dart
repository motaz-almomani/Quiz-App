import 'package:flutter/material.dart';
import '../data/questions_data.dart';
import '../db/db_helper.dart';
import '../models/question_model.dart';
import '../utils/constants.dart';
import '../widgets/answer_option.dart';
import '../widgets/question_card.dart';
import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  final String name;
  final String category;

  const QuizScreen({super.key, required this.name, required this.category});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  List<Question> _questions = [];
  bool _loading = true;
  int currentIndex = 0;
  int score = 0;
  int? selectedIndex;
  bool showFeedback = false;

  @override
  void initState() {
    super.initState();
    _loadQuestions();
  }

  Future<void> _loadQuestions() async {
    await DBHelper.instance.seedIfEmpty(seedQuestions);
    final qs = await DBHelper.instance.getQuestionsByCategory(widget.category);
    setState(() {
      _questions = qs;
      _loading = false;
    });
  }

  void selectAnswer(int index) {
    if (showFeedback) return;
    setState(() {
      selectedIndex = index;
      showFeedback = true;
      if (index == _questions[currentIndex].correctIndex) score++;
    });
  }

  void nextQuestion() {
    if (currentIndex == _questions.length - 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(
            name: widget.name,
            category: widget.category,
            score: score,
            total: _questions.length,
          ),
        ),
      );
      return;
    }
    setState(() {
      currentIndex++;
      selectedIndex = null;
      showFeedback = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    final q = _questions[currentIndex];
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.category} Quiz'),
        backgroundColor: AppConstants.primary,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text('Hello ${widget.name}'),
            const SizedBox(height: 10),
            QuestionCard(questionText: q.text),
            const SizedBox(height: 10),
            ...List.generate(q.options.length, (i) {
              return AnswerOption(
                text: q.options[i],
                isSelected: selectedIndex == i,
                isCorrect: i == q.correctIndex,
                showFeedback: showFeedback,
                onTap: () => selectAnswer(i),
              );
            }),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF9087E5),
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: const Color(0xFF9087E5).withOpacity(0.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: showFeedback ? nextQuestion : null,
                child: Text(currentIndex == _questions.length - 1 ? 'Finish' : 'Next'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}