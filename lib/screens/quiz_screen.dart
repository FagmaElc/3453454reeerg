import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/lesson.dart';
import '../models/question.dart';
import '../data/quiz_data.dart';
import '../providers/progress_provider.dart';

class QuizScreen extends StatefulWidget {
  final Lesson lesson;

  const QuizScreen({super.key, required this.lesson});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentIndex = 0;
  int _score = 0;
  bool _showResult = false;
  bool _lessonPassed = false; // новое поле для запоминания результата

  void _checkAnswer(int selectedIndex) async {
    final progress = Provider.of<ProgressProvider>(context, listen: false);
    final question = _questions[_currentIndex];
    final isCorrect = selectedIndex == question.correctIndex;

    if (!isCorrect) {
      progress.loseLife();
      if (progress.lives == 0) {
        setState(() {
          _showResult = true;
          _lessonPassed = false; // если жизни закончились, то урок не пройден
        });
        return;
      }
    } else {
      _score++;
    }

    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
      });
    } else {
      final minScorePercent = 0.5;
      final actualScorePercent = _score / _questions.length;

      final lessonPassed = progress.lives > 0 && actualScorePercent >= minScorePercent;

      if (lessonPassed) {
        await progress.completeLesson(widget.lesson.id, context);
      }

      setState(() {
        _showResult = true;
        _lessonPassed = lessonPassed;
      });
    }
  }

  List<Question> get _questions => quizData[widget.lesson.id] ?? [];

  @override
  Widget build(BuildContext context) {
    final progress = Provider.of<ProgressProvider>(context);

    if (_showResult) {
      return Scaffold(
        appBar: AppBar(title: const Text('Результат')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Ты ответил правильно на $_score из ${_questions.length}'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context, _lessonPassed);
                },
                child: const Text('Продолжить'),
              ),
            ],
          ),
        ),
      );
    }

    final question = _questions[_currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text('Вопрос ${_currentIndex + 1}'),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: List.generate(
                progress.lives,
                (index) => const Icon(Icons.favorite, color: Colors.red),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(question.questionText, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 24),
            ...List.generate(question.options.length, (index) {
              return ElevatedButton(
                onPressed: (progress.lives > 0) ? () => _checkAnswer(index) : null,
                child: Text(question.options[index]),
              );
            }),
            if (progress.lives == 0) ...[
              const SizedBox(height: 20),
              const Text(
                'У вас закончились жизни. Подождите, пока они восстановятся.',
                style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
