import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import '../providers/progress_provider.dart';
import '../data/achievements_data.dart'; // список достижений

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final progressProvider = Provider.of<ProgressProvider>(context);

    final user = userProvider.currentUser;
    final xp = progressProvider.xp;
    final streak = progressProvider.streakCount;
    final completed = progressProvider.completedLessonIds.length;
    final earnedAchievements = progressProvider.earnedAchievements;

    // допустим, всего 20 уроков
    const totalLessons = 20;
    final progressPercent = completed / totalLessons;

    if (user == null) {
      return const Scaffold(
        body: Center(child: Text('Пользователь не авторизован')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Профиль')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 👤 Информация о пользователе
            Text('Имя: ${user.name}', style: Theme.of(context).textTheme.headlineSmall),
            Text('Email: ${user.email}', style: Theme.of(context).textTheme.titleMedium),

            const SizedBox(height: 24),

            // 📊 Прогресс-бар
            const Text('Прогресс обучения', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            LinearProgressIndicator(value: progressPercent),
            const SizedBox(height: 8),
            Text('${(progressPercent * 100).toStringAsFixed(1)}% пройдено ($completed из $totalLessons уроков)'),
            const SizedBox(height: 24),

            // ⭐ Статистика
            _buildStatRow('🔥 Огонёк', '$streak дней подряд'),
            _buildStatRow('⭐ Опыт', '$xp XP'),
            const SizedBox(height: 24),

            // 🏆 Достижения
            const Text('Достижения', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: achievements.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1,
              ),
              itemBuilder: (context, index) {
                final achievement = achievements[index];
                final earned = earnedAchievements.contains(achievement.id);

                return Tooltip(
                  message: achievement.description,
                  child: Column(
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: earned ? Colors.teal.shade100 : Colors.grey.shade300,
                          ),
                          padding: const EdgeInsets.all(12),
                          child: Icon(
                            _getAchievementIcon(achievement.id),
                            size: 48,
                            color: earned ? Colors.teal.shade700 : Colors.grey,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        achievement.title,
                        style: TextStyle(
                          fontSize: 12,
                          color: earned ? Colors.black : Colors.grey,
                          fontWeight: earned ? FontWeight.bold : FontWeight.normal,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 16)),
          Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  IconData _getAchievementIcon(String id) {
    switch (id) {
      case 'first_lesson':
        return Icons.school;
      case 'five_lessons':
        return Icons.star;
      case 'ten_lessons':
        return Icons.star_border;
      case 'lives_lost_zero':
        return Icons.favorite;
      default:
        return Icons.emoji_events;
    }
  }
}
