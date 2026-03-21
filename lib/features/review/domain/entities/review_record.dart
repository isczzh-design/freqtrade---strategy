class ReviewRecord {
  const ReviewRecord({
    required this.id,
    required this.wordId,
    this.reviewPlanId,
    required this.mode,
    required this.correctAnswer,
    required this.isCorrect,
    required this.hintUsed,
    required this.reviewedAt,
    this.userAnswer,
    this.durationMs,
  });

  final String id;
  final String wordId;
  final String? reviewPlanId;
  final String mode;
  final String? userAnswer;
  final String correctAnswer;
  final bool isCorrect;
  final bool hintUsed;
  final String reviewedAt;
  final int? durationMs;
}
