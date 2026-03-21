import 'package:vocab_review_app/features/review/data/datasources/review_local_data_source.dart';
import 'package:vocab_review_app/features/stats/data/datasources/stats_local_data_source.dart';
import 'package:vocab_review_app/features/stats/data/models/daily_stats_model.dart';
import 'package:vocab_review_app/features/stats/domain/entities/daily_stats.dart';
import 'package:vocab_review_app/features/stats/domain/repositories/stats_repository.dart';

class StatsRepositoryImpl implements StatsRepository {
  StatsRepositoryImpl(this._reviewLocal, this._statsLocal);

  final ReviewLocalDataSource _reviewLocal;
  final StatsLocalDataSource _statsLocal;

  @override
  Future<DailyStats> getTodayStats({required String todayKey, required int dueCount, required int completedCount, required int learnedCount, required int totalMemorized}) async {
    final totalCorrect = await _reviewLocal.getTotalCorrectCount();
    final totalWrong = await _reviewLocal.getTotalWrongCount();
    final totalHints = await _reviewLocal.getTotalHintUsedCount();
    final stats = DailyStatsModel(
      date: todayKey,
      reviewDueCount: dueCount,
      reviewCompletedCount: completedCount,
      newLearnedCount: learnedCount,
      totalAnsweredCount: totalCorrect + totalWrong,
      totalCorrectCount: totalCorrect,
      totalWrongCount: totalWrong,
      totalHintUsedCount: totalHints,
      studyDurationMs: 0,
      streakDays: learnedCount > 0 || completedCount > 0 ? 1 : 0,
    );
    await _statsLocal.upsert(stats);
    return stats;
  }
}
