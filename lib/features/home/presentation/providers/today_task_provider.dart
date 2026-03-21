import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:vocab_review_app/core/utils/date_utils.dart';
import 'package:vocab_review_app/features/review/data/datasources/review_local_data_source.dart';
import 'package:vocab_review_app/features/review/data/repositories/review_repository_impl.dart';
import 'package:vocab_review_app/features/review/domain/entities/review_queue_item.dart';
import 'package:vocab_review_app/features/review/domain/repositories/review_repository.dart';
import 'package:vocab_review_app/features/review/domain/services/spaced_repetition_scheduler.dart';
import 'package:vocab_review_app/features/settings/data/datasources/settings_local_data_source.dart';
import 'package:vocab_review_app/features/settings/data/repositories/settings_repository_impl.dart';
import 'package:vocab_review_app/features/settings/domain/entities/app_settings.dart';
import 'package:vocab_review_app/features/settings/domain/repositories/settings_repository.dart';
import 'package:vocab_review_app/features/stats/data/datasources/stats_local_data_source.dart';
import 'package:vocab_review_app/features/stats/data/repositories/stats_repository_impl.dart';
import 'package:vocab_review_app/features/stats/domain/entities/daily_stats.dart';
import 'package:vocab_review_app/features/stats/domain/repositories/stats_repository.dart';
import 'package:vocab_review_app/features/vocabulary/data/datasources/mock_vocabulary_remote_data_source.dart';
import 'package:vocab_review_app/features/vocabulary/data/datasources/vocabulary_local_data_source.dart';
import 'package:vocab_review_app/features/vocabulary/data/repositories/vocabulary_repository_impl.dart';
import 'package:vocab_review_app/features/vocabulary/domain/entities/word.dart';
import 'package:vocab_review_app/features/vocabulary/domain/repositories/vocabulary_repository.dart';

final uuidProvider = Provider((ref) => const Uuid());
final schedulerProvider = Provider((ref) => const SpacedRepetitionScheduler());
final reviewLocalDataSourceProvider = Provider((ref) => ReviewLocalDataSource());
final settingsLocalDataSourceProvider = Provider((ref) => SettingsLocalDataSource());
final statsLocalDataSourceProvider = Provider((ref) => StatsLocalDataSource());
final vocabularyLocalDataSourceProvider = Provider((ref) => VocabularyLocalDataSource());
final vocabularyRepositoryProvider = Provider<VocabularyRepository>((ref) => VocabularyRepositoryImpl(MockVocabularyRemoteDataSource(), ref.watch(vocabularyLocalDataSourceProvider)));
final reviewRepositoryProvider = Provider<ReviewRepository>((ref) => ReviewRepositoryImpl(ref.watch(reviewLocalDataSourceProvider)));
final settingsRepositoryProvider = Provider<SettingsRepository>((ref) => SettingsRepositoryImpl(ref.watch(settingsLocalDataSourceProvider)));
final statsRepositoryProvider = Provider<StatsRepository>((ref) => StatsRepositoryImpl(ref.watch(reviewLocalDataSourceProvider), ref.watch(statsLocalDataSourceProvider)));

class TodayTaskState {
  const TodayTaskState({
    required this.settings,
    required this.reviewQueue,
    required this.completedReviewCount,
    required this.todayLearnedCount,
    required this.totalMemorizedCount,
    required this.wordsCache,
    required this.stats,
  });

  final AppSettings settings;
  final List<ReviewQueueItem> reviewQueue;
  final int completedReviewCount;
  final int todayLearnedCount;
  final int totalMemorizedCount;
  final List<Word> wordsCache;
  final DailyStats stats;

  int get dueReviewCount => reviewQueue.length;
  bool get canStartLearning => dueReviewCount == 0;
}

final todayTaskProvider = FutureProvider<TodayTaskState>((ref) async {
  final settingsRepo = ref.watch(settingsRepositoryProvider);
  final reviewRepo = ref.watch(reviewRepositoryProvider);
  final vocabRepo = ref.watch(vocabularyRepositoryProvider);
  final statsRepo = ref.watch(statsRepositoryProvider);
  final reviewLocal = ref.watch(reviewLocalDataSourceProvider);
  final today = AppDateUtils.toDateKey(DateTime.now());
  final settings = await settingsRepo.getSettings();
  await vocabRepo.ensureSeeded(settings.selectedSourceCode);
  final allWords = await vocabRepo.fetchWords(sourceCode: settings.selectedSourceCode, limit: 100, offset: 0);
  final plans = await reviewRepo.getPendingPlansDueOnOrBefore(today);
  final wordsById = {for (final word in allWords) word.id: word};
  final queue = plans.where((plan) => wordsById.containsKey(plan.wordId)).map((plan) => ReviewQueueItem(word: wordsById[plan.wordId]!, plan: plan)).toList();
  final completed = await reviewRepo.getCompletedReviewCount(today);
  final learnedCount = await reviewLocal.getTodayLearnedCount(today);
  final totalMemorized = await reviewRepo.getTotalMemorizedWordCount();
  final stats = await statsRepo.getTodayStats(
    todayKey: today,
    dueCount: queue.length,
    completedCount: completed,
    learnedCount: learnedCount,
    totalMemorized: totalMemorized,
  );
  return TodayTaskState(
    settings: settings,
    reviewQueue: queue,
    completedReviewCount: completed,
    todayLearnedCount: learnedCount,
    totalMemorizedCount: totalMemorized,
    wordsCache: allWords,
    stats: stats,
  );
});
