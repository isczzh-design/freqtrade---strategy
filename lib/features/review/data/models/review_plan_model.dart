import 'package:vocab_review_app/features/review/domain/entities/review_plan.dart';

class ReviewPlanModel extends ReviewPlan {
  const ReviewPlanModel({
    required super.id,
    required super.wordId,
    required super.stage,
    required super.dueDate,
    required super.status,
    required super.modeACompleted,
    required super.modeBCompleted,
    required super.hintUsedCount,
    super.completedAt,
  });

  Map<String, Object?> toMap() => {
        'id': id,
        'word_id': wordId,
        'stage': stage,
        'due_date': dueDate,
        'status': status,
        'mode_a_completed': modeACompleted ? 1 : 0,
        'mode_b_completed': modeBCompleted ? 1 : 0,
        'hint_used_count': hintUsedCount,
        'completed_at': completedAt,
      };

  factory ReviewPlanModel.fromMap(Map<String, Object?> map) {
    return ReviewPlanModel(
      id: map['id'] as String,
      wordId: map['word_id'] as String,
      stage: map['stage'] as int,
      dueDate: map['due_date'] as String,
      status: map['status'] as String,
      modeACompleted: (map['mode_a_completed'] as int) == 1,
      modeBCompleted: (map['mode_b_completed'] as int) == 1,
      hintUsedCount: map['hint_used_count'] as int? ?? 0,
      completedAt: map['completed_at'] as String?,
    );
  }
}
