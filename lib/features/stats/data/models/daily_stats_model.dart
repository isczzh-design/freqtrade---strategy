import 'package:vocab_review_app/features/stats/domain/entities/daily_stats.dart';

class DailyStatsModel extends DailyStats {
  const DailyStatsModel({
    required super.date,
    required super.reviewDueCount,
    required super.reviewCompletedCount,
    required super.newLearnedCount,
    required super.totalAnsweredCount,
    required super.totalCorrectCount,
    required super.totalWrongCount,
    required super.totalHintUsedCount,
    required super.studyDurationMs,
    required super.streakDays,
  });
}
