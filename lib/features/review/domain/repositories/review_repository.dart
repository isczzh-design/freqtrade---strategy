import 'package:vocab_review_app/features/review/domain/entities/review_plan.dart';
import 'package:vocab_review_app/features/review/domain/entities/review_record.dart';
import 'package:vocab_review_app/features/review/domain/entities/word_progress.dart';

abstract class ReviewRepository {
  Future<void> savePlans(List<ReviewPlan> plans);
  Future<List<ReviewPlan>> getPendingPlansDueOnOrBefore(String date);
  Future<void> updatePlan(ReviewPlan plan);
  Future<void> saveRecord(ReviewRecord record);
  Future<WordProgress?> getProgress(String wordId);
  Future<void> upsertProgress(WordProgress progress);
  Future<int> getCompletedReviewCount(String date);
  Future<int> getTotalMemorizedWordCount();
}
