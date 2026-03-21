import 'package:sqflite/sqflite.dart';
import 'package:vocab_review_app/core/database/app_database.dart';
import 'package:vocab_review_app/features/stats/data/models/daily_stats_model.dart';

class StatsLocalDataSource {
  Future<void> upsert(DailyStatsModel stats) async {
    final db = await AppDatabase.instance.database;
    await db.insert(
      'daily_stats',
      {
        'date': stats.date,
        'review_due_count': stats.reviewDueCount,
        'review_completed_count': stats.reviewCompletedCount,
        'new_learned_count': stats.newLearnedCount,
        'total_answered_count': stats.totalAnsweredCount,
        'total_correct_count': stats.totalCorrectCount,
        'total_wrong_count': stats.totalWrongCount,
        'total_hint_used_count': stats.totalHintUsedCount,
        'study_duration_ms': stats.studyDurationMs,
        'streak_days': stats.streakDays,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }
}
