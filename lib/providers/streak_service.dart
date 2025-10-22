import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';

class StreakService {
  static const _lastCompletedDateKey = 'last_completed_date';
  static const _streakKey = 'current_streak';

  Future<int> getStreak() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_streakKey) ?? 0;
  }

  Future<void> updateStreakOnLessonCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now();
    final todayStr = DateFormat('yyyy-MM-dd').format(now);

    final lastDateStr = prefs.getString(_lastCompletedDateKey);
    if (lastDateStr == todayStr) return; // уже сегодня обновляли

    int streak = prefs.getInt(_streakKey) ?? 0;

    if (lastDateStr != null) {
      final lastDate = DateFormat('yyyy-MM-dd').parse(lastDateStr);
      final difference = now.difference(lastDate).inDays;

      if (difference == 1) {
        streak += 1; // Продолжаем серию
      } else if (difference > 1) {
        streak = 1; // Серия сброшена, начинаем заново
      }
    } else {
      streak = 1; // Первая серия
    }

    await prefs.setInt(_streakKey, streak);
    await prefs.setString(_lastCompletedDateKey, todayStr);
  }
}
