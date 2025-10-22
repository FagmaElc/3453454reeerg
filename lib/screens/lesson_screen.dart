import 'package:flutter/material.dart';
import '../models/course.dart';
import '../models/lesson.dart';
import '../screens/lecture_screen.dart';
import 'package:provider/provider.dart';
import '../providers/progress_provider.dart';

class LessonsScreen extends StatelessWidget {
  final Course course;

  const LessonsScreen({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    final progress = Provider.of<ProgressProvider>(context);
    final allIds = course.lessons.map((l) => l.id).toList();

    return Scaffold(
      appBar: AppBar(
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(course.title),
              Consumer<ProgressProvider>(
                builder: (context, progress, _) => Row(
                  children: [
                    const Icon(Icons.star, size: 18, color: Colors.amber),
                    const SizedBox(width: 4),
                    Text('${progress.xp} XP'),
                    const SizedBox(width: 16),
                    if (progress.streakCount > 0) ...[
                      const Icon(Icons.local_fire_department, size: 20, color: Colors.redAccent),
                      const SizedBox(width: 4),
                      Text('${progress.streakCount} день${progress.streakCount > 1 ? 'ей' : ''} подряд'),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
 
      body: ListView.builder(
        itemCount: course.lessons.length,
        itemBuilder: (context, index) {
          final lesson = course.lessons[index];

          final isUnlocked = progress.isUnlocked(lesson.id, allIds);
          final isCompleted = progress.isCompleted(lesson.id);

          IconData icon = isCompleted
              ? Icons.check_circle
              : isUnlocked
                  ? Icons.lock_open
                  : Icons.lock;

          return ListTile(
            leading: Icon(icon),
            title: Text(lesson.title),
            onTap: !isUnlocked
                ? null
                : () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => LectureScreen(lesson: lesson),
                      ),
                    );
                  },
          );
        },
      ),
    );
  }
}
