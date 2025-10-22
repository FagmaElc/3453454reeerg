import 'lesson.dart';

class Course {
  final String id;
  final String title;
  final String description;
  final String coverImagePath; // путь к изображению обложки
  final List<Lesson> lessons;

  Course({
    required this.id,
    required this.title,
    required this.description,
    required this.coverImagePath, // не забудь передавать это при создании
    required this.lessons,
  });
}
