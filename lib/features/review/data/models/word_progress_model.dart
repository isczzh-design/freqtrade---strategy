import 'package:vocab_review_app/features/review/domain/entities/word_progress.dart';

class WordProgressModel extends WordProgress {
  const WordProgressModel({
    required super.wordId,
    super.firstLearnedAt,
    super.lastReviewedAt,
    super.currentStage,
    super.totalReviewCount,
    super.totalCorrectCount,
    super.totalWrongCount,
    super.totalHintUsedCount,
    super.masteryStatus,
  });

  Map<String, Object?> toMap() => {
        'word_id': wordId,
        'first_learned_at': firstLearnedAt,
        'last_reviewed_at': lastReviewedAt,
        'current_stage': currentStage,
        'total_review_count': totalReviewCount,
        'total_correct_count': totalCorrectCount,
        'total_wrong_count': totalWrongCount,
        'total_hint_used_count': totalHintUsedCount,
        'mastery_status': masteryStatus,
      };

  factory WordProgressModel.fromMap(Map<String, Object?> map) {
    return WordProgressModel(
      wordId: map['word_id'] as String,
      firstLearnedAt: map['first_learned_at'] as String?,
      lastReviewedAt: map['last_reviewed_at'] as String?,
      currentStage: map['current_stage'] as int? ?? 0,
      totalReviewCount: map['total_review_count'] as int? ?? 0,
      totalCorrectCount: map['total_correct_count'] as int? ?? 0,
      totalWrongCount: map['total_wrong_count'] as int? ?? 0,
      totalHintUsedCount: map['total_hint_used_count'] as int? ?? 0,
      masteryStatus: map['mastery_status'] as String? ?? 'new',
    );
  }
}
