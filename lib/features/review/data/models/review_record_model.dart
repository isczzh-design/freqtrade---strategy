import 'package:vocab_review_app/features/review/domain/entities/review_record.dart';

class ReviewRecordModel extends ReviewRecord {
  const ReviewRecordModel({
    required super.id,
    required super.wordId,
    super.reviewPlanId,
    required super.mode,
    super.userAnswer,
    required super.correctAnswer,
    required super.isCorrect,
    required super.hintUsed,
    required super.reviewedAt,
    super.durationMs,
  });

  Map<String, Object?> toMap() => {
        'id': id,
        'word_id': wordId,
        'review_plan_id': reviewPlanId,
        'mode': mode,
        'user_answer': userAnswer,
        'correct_answer': correctAnswer,
        'is_correct': isCorrect ? 1 : 0,
        'hint_used': hintUsed ? 1 : 0,
        'reviewed_at': reviewedAt,
        'duration_ms': durationMs,
      };
}
