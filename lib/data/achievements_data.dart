import '../models/achievement.dart';

// В achievements.dart
final List<Achievement> achievements = [
  Achievement(
    id: 'first_lesson',
    title: 'Первый урок',
    description: 'Пройди первый урок.',
    condition: (progress) => progress.completedLessonIds.contains('lesson_1'),
  ),
  Achievement(
    id: 'five_lessons',
    title: 'Пятикратный успех',
    description: 'Пройди 5 уроков.',
    condition: (progress) => progress.completedLessonIds.length >= 5,
  ),
  Achievement(
    id: 'ten_lessons',
    title: 'Десятка',
    description: 'Пройди 10 уроков.',
    condition: (progress) => progress.completedLessonIds.length >= 10,
  ),
  Achievement(
    id: 'lives_lost_zero',
    title: 'Идеальный результат',
    description: 'Пройди урок без потери жизней.',
    condition: (progress) => progress.lastLessonLivesLost == 0,
  ),
];
