import 'package:uuid/uuid.dart';
import 'package:vocab_review_app/core/constants/review_constants.dart';
import 'package:vocab_review_app/core/utils/date_utils.dart';
import 'package:vocab_review_app/features/review/domain/entities/review_plan.dart';

class SpacedRepetitionScheduler {
  const SpacedRepetitionScheduler({Uuid uuid = const Uuid()}) : _uuid = uuid;

  final Uuid _uuid;

  List<ReviewPlan> generatePlans({required String wordId, required DateTime learnedAt}) {
    return ReviewConstants.reviewOffsetsAfterLearning.asMap().entries.map((entry) {
      final dueDate = AppDateUtils.toDateKey(AppDateUtils.dateOnly(learnedAt).add(Duration(days: entry.value)));
      return ReviewPlan(
        id: _uuid.v4(),
        wordId: wordId,
        stage: entry.key + 1,
        dueDate: dueDate,
        status: ReviewConstants.reviewStatusPending,
        modeACompleted: false,
        modeBCompleted: false,
        hintUsedCount: 0,
      );
    }).toList();
  }

  bool isDue(ReviewPlan plan, DateTime today) {
    return plan.status == ReviewConstants.reviewStatusPending && AppDateUtils.isOnOrBefore(plan.dueDate, today);
  }

  ReviewPlan updateModeCompletion(ReviewPlan plan, {required String mode, required bool hintUsed, required DateTime now}) {
    final modeA = mode == ReviewConstants.modeA ? true : plan.modeACompleted;
    final modeB = mode == ReviewConstants.modeB ? true : plan.modeBCompleted;
    final completed = modeA && modeB;
    return ReviewPlan(
      id: plan.id,
      wordId: plan.wordId,
      stage: plan.stage,
      dueDate: plan.dueDate,
      status: completed ? ReviewConstants.reviewStatusCompleted : plan.status,
      modeACompleted: modeA,
      modeBCompleted: modeB,
      hintUsedCount: plan.hintUsedCount + (hintUsed ? 1 : 0),
      completedAt: completed ? now.toIso8601String() : plan.completedAt,
    );
  }
}
