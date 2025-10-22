import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/lesson.dart';
import '../screens/lesson_screen.dart';

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Курсы'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.pushNamed(context, '/profile');
            },
          ),
        ],
      ),

      body: ListView.builder(
        itemCount: mockCourses.length,
        itemBuilder: (context, index) {
          final course = mockCourses[index];
          return Card(
            child: ListTile(
              title: Text(course.title),
              subtitle: Text(course.description),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => LessonsScreen(course: course),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
