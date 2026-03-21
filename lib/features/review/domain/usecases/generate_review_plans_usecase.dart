import 'package:vocab_review_app/features/review/domain/entities/review_plan.dart';
import 'package:vocab_review_app/features/review/domain/services/spaced_repetition_scheduler.dart';

class GenerateReviewPlansUseCase {
  const GenerateReviewPlansUseCase(this._scheduler);

  final SpacedRepetitionScheduler _scheduler;

  List<ReviewPlan> call({required String wordId, required DateTime learnedAt}) {
    return _scheduler.generatePlans(wordId: wordId, learnedAt: learnedAt);
  }
}
