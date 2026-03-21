import 'package:vocab_review_app/features/review/data/datasources/review_local_data_source.dart';
import 'package:vocab_review_app/features/review/data/models/review_plan_model.dart';
import 'package:vocab_review_app/features/review/data/models/review_record_model.dart';
import 'package:vocab_review_app/features/review/data/models/word_progress_model.dart';
import 'package:vocab_review_app/features/review/domain/entities/review_plan.dart';
import 'package:vocab_review_app/features/review/domain/entities/review_record.dart';
import 'package:vocab_review_app/features/review/domain/entities/word_progress.dart';
import 'package:vocab_review_app/features/review/domain/repositories/review_repository.dart';

class ReviewRepositoryImpl implements ReviewRepository {
  ReviewRepositoryImpl(this._local);

  final ReviewLocalDataSource _local;

  @override
  Future<void> savePlans(List<ReviewPlan> plans) {
    return _local.savePlans(plans.map((e) => ReviewPlanModel(
      id: e.id,
      wordId: e.wordId,
      stage: e.stage,
      dueDate: e.dueDate,
      status: e.status,
      modeACompleted: e.modeACompleted,
      modeBCompleted: e.modeBCompleted,
      hintUsedCount: e.hintUsedCount,
      completedAt: e.completedAt,
    )).toList());
  }

  @override
  Future<List<ReviewPlan>> getPendingPlansDueOnOrBefore(String date) => _local.getPendingPlansDueOnOrBefore(date);

  @override
  Future<void> saveRecord(ReviewRecord record) => _local.saveRecord(ReviewRecordModel(
    id: record.id,
    wordId: record.wordId,
    reviewPlanId: record.reviewPlanId,
    mode: record.mode,
    userAnswer: record.userAnswer,
    correctAnswer: record.correctAnswer,
    isCorrect: record.isCorrect,
    hintUsed: record.hintUsed,
    reviewedAt: record.reviewedAt,
    durationMs: record.durationMs,
  ));

  @override
  Future<void> updatePlan(ReviewPlan plan) => _local.updatePlan(ReviewPlanModel(
    id: plan.id,
    wordId: plan.wordId,
    stage: plan.stage,
    dueDate: plan.dueDate,
    status: plan.status,
    modeACompleted: plan.modeACompleted,
    modeBCompleted: plan.modeBCompleted,
    hintUsedCount: plan.hintUsedCount,
    completedAt: plan.completedAt,
  ));

  @override
  Future<WordProgress?> getProgress(String wordId) => _local.getProgress(wordId);

  @override
  Future<void> upsertProgress(WordProgress progress) => _local.upsertProgress(WordProgressModel(
    wordId: progress.wordId,
    firstLearnedAt: progress.firstLearnedAt,
    lastReviewedAt: progress.lastReviewedAt,
    currentStage: progress.currentStage,
    totalReviewCount: progress.totalReviewCount,
    totalCorrectCount: progress.totalCorrectCount,
    totalWrongCount: progress.totalWrongCount,
    totalHintUsedCount: progress.totalHintUsedCount,
    masteryStatus: progress.masteryStatus,
  ));

  @override
  Future<int> getCompletedReviewCount(String date) => _local.getCompletedReviewCount(date);

  @override
  Future<int> getTotalMemorizedWordCount() => _local.getTotalMemorizedWordCount();
}
