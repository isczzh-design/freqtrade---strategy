import 'package:vocab_review_app/features/review/domain/entities/review_plan.dart';
import 'package:vocab_review_app/features/vocabulary/domain/entities/word.dart';

class ReviewQueueItem {
  const ReviewQueueItem({required this.word, required this.plan});

  final Word word;
  final ReviewPlan plan;
}
