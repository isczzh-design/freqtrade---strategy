import 'package:flutter_test/flutter_test.dart';
import 'package:vocab_review_app/features/review/domain/services/spaced_repetition_scheduler.dart';

void main() {
  test('generatePlans creates 5 fixed review nodes', () {
    const scheduler = SpacedRepetitionScheduler();
    final plans = scheduler.generatePlans(wordId: 'word_1', learnedAt: DateTime(2026, 3, 21));

    expect(plans.length, 5);
    expect(plans[0].dueDate, '2026-03-22');
    expect(plans[1].dueDate, '2026-03-24');
    expect(plans[2].dueDate, '2026-03-27');
    expect(plans[3].dueDate, '2026-04-04');
    expect(plans[4].dueDate, '2026-04-19');
  });
}
