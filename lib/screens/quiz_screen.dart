import 'package:flutter/material.dart';
import '../data/questions_data.dart';
import '../utils/constants.dart';
import '../widgets/answer_option.dart';
import '../widgets/question_card.dart';
import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  final String name;
  const QuizScreen({super.key, required this.name});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}


class _QuizScreenState extends State<QuizScreen> {
  int currentIndex = 0;
  int score = 0;

  int? selectedIndex;
  bool showFeedback = false;

  void selectAnswer(int index) {
    if (showFeedback) return;

    setState(() {
      selectedIndex = index;
      showFeedback = true;

      final q = questions[currentIndex];
      if (index == q.correctIndex) score++;
    });
  }

  void nextQuestion() {
    if (!showFeedback) return;

    final last = currentIndex == questions.length - 1;
    if (last) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(
            score: score,
            total: questions.length,
            name: widget.name, // هنا نرسل الاسم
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
    final q = questions[currentIndex];
    final progressText = 'Question ${currentIndex + 1} of ${questions.length}';

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appTitle),
        backgroundColor: AppConstants.primary,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                progressText,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppConstants.primaryDark,
                ),
              ),
              const SizedBox(height: 10),
              LinearProgressIndicator(
                value: (currentIndex + 1) / questions.length,
                minHeight: 8,
                borderRadius: BorderRadius.circular(99),
                color: AppConstants.primary,
                backgroundColor: Colors.grey.shade200,
              ),
              const SizedBox(height: 16),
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
                height: 48,
                child: ElevatedButton(
                  onPressed: showFeedback ? nextQuestion : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppConstants.primary,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: Colors.grey.shade400,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(currentIndex == questions.length - 1 ? 'Finish' : 'Next'),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Score: $score',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
