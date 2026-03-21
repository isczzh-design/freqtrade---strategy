import 'package:flutter_test/flutter_test.dart';
import 'package:vocab_review_app/core/constants/review_constants.dart';
import 'package:vocab_review_app/features/review/domain/entities/review_plan.dart';
import 'package:vocab_review_app/features/review/domain/services/spaced_repetition_scheduler.dart';

void main() {
  test('due includes overdue and today pending plans', () {
    const scheduler = SpacedRepetitionScheduler();
    const overdue = ReviewPlan(
      id: 'p1',
      wordId: 'w1',
      stage: 1,
      dueDate: '2026-03-20',
      status: ReviewConstants.reviewStatusPending,
      modeACompleted: false,
      modeBCompleted: false,
      hintUsedCount: 0,
    );
    const today = ReviewPlan(
      id: 'p2',
      wordId: 'w2',
      stage: 1,
      dueDate: '2026-03-21',
      status: ReviewConstants.reviewStatusPending,
      modeACompleted: false,
      modeBCompleted: false,
      hintUsedCount: 0,
    );
    const future = ReviewPlan(
      id: 'p3',
      wordId: 'w3',
      stage: 1,
      dueDate: '2026-03-22',
      status: ReviewConstants.reviewStatusPending,
      modeACompleted: false,
      modeBCompleted: false,
      hintUsedCount: 0,
    );

    expect(scheduler.isDue(overdue, DateTime(2026, 3, 21)), isTrue);
    expect(scheduler.isDue(today, DateTime(2026, 3, 21)), isTrue);
    expect(scheduler.isDue(future, DateTime(2026, 3, 21)), isFalse);
  });
}
