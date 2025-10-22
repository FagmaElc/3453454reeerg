import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_html/flutter_html.dart';
import '../models/lesson.dart';
import '../screens/quiz_screen.dart';
import 'package:provider/provider.dart';
import '../providers/progress_provider.dart';


class LectureScreen extends StatefulWidget {
  final Lesson lesson;

  const LectureScreen({super.key, required this.lesson});

  @override
  State<LectureScreen> createState() => _LectureScreenState();
}

class _LectureScreenState extends State<LectureScreen> {
  String _htmlContent = '';

  @override
  void initState() {
    super.initState();
    _loadHtml();
  }

  Future<void> _loadHtml() async {
  try {
    final html = await rootBundle.loadString(widget.lesson.htmlPath);
    setState(() {
      _htmlContent = html;
    });
  } catch (e) {
    print('Ошибка при загрузке HTML: $e');
    setState(() {
      _htmlContent = '<h2 style="color:red;">Не удалось загрузить лекцию</h2>';
    });
  }
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.lesson.title)),
      body: _htmlContent.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Html(data: _htmlContent),
            ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ElevatedButton(
          onPressed: () async {
  final result = await Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => QuizScreen(lesson: widget.lesson),
    ),
  );

  if (result == true) {
    final progress = Provider.of<ProgressProvider>(context, listen: false);
    await progress.completeLesson(widget.lesson.id, context);  // Передаем контекст

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Урок завершён! +10 XP')),
    );

    Navigator.pop(context);
  }
},

          child: const Text('Перейти к тесту'),
        ),
      ),
    );
  }
}
