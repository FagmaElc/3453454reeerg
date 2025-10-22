import '../models/question.dart';

final Map<String, List<Question>> quizData = {
  'anatomy_1': [
    Question(
      questionText: 'Что изучает анатомия?',
      options: ['Растения', 'Строение тела человека', 'Физику', 'Экономику'],
      correctIndex: 1,
    ),
    Question(
      questionText: 'Сколько костей у взрослого человека?',
      options: ['106', '206', '306', '406'],
      correctIndex: 1,
    ),
  ],
  'medeng_1': [
    Question(
      questionText: 'Что значит "blood"?',
      options: ['Кость', 'Кровь', 'Мозг', 'Сердце'],
      correctIndex: 1,
    ),
    Question(
      questionText: 'Переведи "doctor"',
      options: ['Медсестра', 'Пациент', 'Доктор', 'Аптекарь'],
      correctIndex: 2,
    ),
  ],
};
