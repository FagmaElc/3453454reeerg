import '../models/course.dart';
import '../models/lesson.dart';

final List<Course> mockCourses = [
  Course(
    id: 'anatomy',
    title: 'Анатомия',
    description: 'Изучай тело человека!',
    coverImagePath: 'assets/assets/images/i (3).webp',
    lessons: [
      Lesson(
        id: 'anatomy_1',
        title: 'Введение в анатомию',
        htmlPath: 'assets/assets/lessons/anatomy_1.html',
      ),
      Lesson(
        id: 'anatomy_2',
        title: 'Кости и скелет',
        htmlPath: 'assets/assets/lessons/anatomy_2.html',
      ),
      Lesson(
        id: 'anatomy_3',
        title: 'Мышцы',
        htmlPath: 'assets/assets/lessons/anatomy_3.html',

      ),
    ],
  ),
  Course(
    id: 'medenglish',
    title: 'Медицинский английский',
    description: 'Учи термины и фразы!',
    coverImagePath: 'assets/assets/images/black-english-dictionary-book-obhy0rh5tqcs5oru.jpg',
    lessons: [
      Lesson(
        id: 'medeng_1',
        title: 'Basic Terms',
        htmlPath: 'assets/assets/lessons/medeng_1.html',
      ),
      Lesson(
        id: 'medeng_2',
        title: 'Anatomical Vocabulary',
        htmlPath: 'assets/assets/lessons/medeng_2.html',

      ),
    ],
  ),
];
