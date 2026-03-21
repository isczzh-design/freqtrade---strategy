import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vocab_review_app/core/utils/date_utils.dart';
import 'package:vocab_review_app/features/home/presentation/providers/today_task_provider.dart';

final statsProvider = FutureProvider((ref) async {
  final task = await ref.watch(todayTaskProvider.future);
  final todayKey = AppDateUtils.toDateKey(DateTime.now());
  final wordProgressList = await ref.watch(reviewLocalDataSourceProvider).getWordProgressList();
  return {
    'date': todayKey,
    'dueReviewCount': task.dueReviewCount,
    'completedReviewCount': task.completedReviewCount,
    'newLearnedCount': task.todayLearnedCount,
    'totalMemorizedCount': task.totalMemorizedCount,
    'dailyAccuracy': task.stats.dailyAccuracy,
    'totalAnsweredCount': task.stats.totalAnsweredCount,
    'totalWrongCount': task.stats.totalWrongCount,
    'totalHintUsedCount': task.stats.totalHintUsedCount,
    'wordProgressList': wordProgressList,
  };
});
