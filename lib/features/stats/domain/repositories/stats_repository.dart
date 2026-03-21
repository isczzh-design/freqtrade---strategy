import 'package:vocab_review_app/features/stats/domain/entities/daily_stats.dart';

abstract class StatsRepository {
  Future<DailyStats> getTodayStats({required String todayKey, required int dueCount, required int completedCount, required int learnedCount, required int totalMemorized});
}
