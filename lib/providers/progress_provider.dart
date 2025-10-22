import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';
import '../models/user.dart';
import '../data/achievements_data.dart'; // обязательно подключи!

class ProgressProvider with ChangeNotifier {
  int _xp = 0;
  int _lives = 5;
  DateTime? _lastLifeUpdate;
  Set<String> _completedLessons = {};
  int _streakCount = 0;
  String? _lastActiveDateString;

  Set<String> _earnedAchievements = {};  // <-- Добавлено

  User? _user;
  String get _userId => _user?.id ?? 'unknown';

  void setUser(User user) {
    _user = user;
  }

  int get xp => _xp;
  int get lives => _lives;
  int get streakCount => _streakCount;
  Set<String> get completedLessonIds => _completedLessons;
  Set<String> get earnedAchievements => _earnedAchievements;

  Future<void> loadProgress() async {
    if (_user == null) return;
    final prefs = await SharedPreferences.getInstance();

    _xp = prefs.getInt('xp_$_userId') ?? 0;
    _lives = prefs.getInt('lives_$_userId') ?? 5;
    _streakCount = prefs.getInt('streak_$_userId') ?? 0;
    _lastActiveDateString = prefs.getString('lastActive_$_userId');
    _completedLessons = (prefs.getStringList('completed_$_userId') ?? []).toSet();
    _earnedAchievements = (prefs.getStringList('achievements_$_userId') ?? []).toSet();

    final timestamp = prefs.getInt('lastLifeUpdate_$_userId');
    if (timestamp != null) {
      _lastLifeUpdate = DateTime.fromMillisecondsSinceEpoch(timestamp);
    }

    updateLives();
    notifyListeners();
  }

  Future<void> saveProgress() async {
    if (_user == null) return;
    final prefs = await SharedPreferences.getInstance();

    await prefs.setInt('xp_$_userId', _xp);
    await prefs.setInt('lives_$_userId', _lives);
    await prefs.setInt('streak_$_userId', _streakCount);
    await prefs.setString('lastActive_$_userId', _lastActiveDateString ?? '');
    await prefs.setStringList('completed_$_userId', _completedLessons.toList());
    await prefs.setStringList('achievements_$_userId', _earnedAchievements.toList());
    if (_lastLifeUpdate != null) {
      await prefs.setInt('lastLifeUpdate_$_userId', _lastLifeUpdate!.millisecondsSinceEpoch);
    }
  }

Future<void> completeLesson(String lessonId, BuildContext context) async {
  _completedLessons.add(lessonId);
  _xp += 10;
  await updateStreak();

  for (var achievement in achievements) {
    if (achievement.condition(this) && !hasAchievement(achievement.id)) {
      await earnAchievement(achievement.id);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Достижение получено: ${achievement.title}'),
          duration: Duration(seconds: 3),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  await saveProgress();
  notifyListeners();
}



  Future<void> updateStreak() async {
    final now = DateTime.now();
    final todayStr = DateFormat('yyyy-MM-dd').format(now);

    if (_lastActiveDateString == todayStr) return;

    if (_lastActiveDateString != null) {
      final lastDate = DateFormat('yyyy-MM-dd').parse(_lastActiveDateString!);
      final diff = now.difference(lastDate).inDays;

      if (diff == 1) {
        _streakCount++;
      } else if (diff > 1) {
        _streakCount = 1;
      }
    } else {
      _streakCount = 1;
    }

    _lastActiveDateString = todayStr;
    await saveProgress();
    notifyListeners();
  }

  Future<void> updateLives() async {
    final now = DateTime.now();
    if (_lastLifeUpdate != null) {
      final diff = now.difference(_lastLifeUpdate!).inMinutes;
      final livesToRestore = diff ~/ 30;
      if (livesToRestore > 0 && _lives < 5) {
        _lives = (_lives + livesToRestore).clamp(0, 5);
        _lastLifeUpdate = now;
        await saveProgress(); // добавлено сохранение после обновления жизней
        notifyListeners();
      }
    } else {
      _lastLifeUpdate = now;
    }
  }
  int lastLessonLivesLost = 0;
  
  Future<void> loseLife() async {
    if (_lives > 0) {
      _lives--;
      _lastLifeUpdate = DateTime.now();
      await saveProgress();  // await добавлен
      notifyListeners();
    }
  }

  bool isCompleted(String lessonId) => _completedLessons.contains(lessonId);

  bool isUnlocked(String lessonId, List<String> allLessons) {
    final index = allLessons.indexOf(lessonId);
    if (index == 0) return true;
    return _completedLessons.contains(allLessons[index - 1]);
  }

  Future<void> earnAchievement(String achievementId) async {
    if (!_earnedAchievements.contains(achievementId)) {
      _earnedAchievements.add(achievementId);
      await saveProgress();
      notifyListeners();
    }
  }

  bool hasAchievement(String achievementId) {
    return _earnedAchievements.contains(achievementId);
  }
}
