import '../providers/progress_provider.dart';

class Achievement {
  final String id;
  final String title;
  final String description;
  final bool Function(ProgressProvider) condition;

  Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.condition,
  });
}
