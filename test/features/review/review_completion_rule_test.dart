import 'package:flutter_test/flutter_test.dart';
import 'package:vocab_review_app/core/constants/review_constants.dart';
import 'package:vocab_review_app/features/review/domain/entities/review_plan.dart';
import 'package:vocab_review_app/features/review/domain/services/spaced_repetition_scheduler.dart';

void main() {
  test('review round completes only when A and B both pass', () {
    const scheduler = SpacedRepetitionScheduler();
    const plan = ReviewPlan(
      id: 'p1',
      wordId: 'w1',
      stage: 1,
      dueDate: '2026-03-22',
      status: ReviewConstants.reviewStatusPending,
      modeACompleted: false,
      modeBCompleted: false,
      hintUsedCount: 0,
    );

    final afterA = scheduler.updateModeCompletion(plan, mode: ReviewConstants.modeA, hintUsed: false, now: DateTime(2026, 3, 22));
    expect(afterA.modeACompleted, isTrue);
    expect(afterA.modeBCompleted, isFalse);
    expect(afterA.status, ReviewConstants.reviewStatusPending);

    final afterB = scheduler.updateModeCompletion(afterA, mode: ReviewConstants.modeB, hintUsed: false, now: DateTime(2026, 3, 22));
    expect(afterB.modeACompleted, isTrue);
    expect(afterB.modeBCompleted, isTrue);
    expect(afterB.status, ReviewConstants.reviewStatusCompleted);
  });
}
