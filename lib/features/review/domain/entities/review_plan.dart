class ReviewPlan {
  const ReviewPlan({
    required this.id,
    required this.wordId,
    required this.stage,
    required this.dueDate,
    required this.status,
    required this.modeACompleted,
    required this.modeBCompleted,
    required this.hintUsedCount,
    this.completedAt,
  });

  final String id;
  final String wordId;
  final int stage;
  final String dueDate;
  final String status;
  final bool modeACompleted;
  final bool modeBCompleted;
  final int hintUsedCount;
  final String? completedAt;

  bool get isRoundCompleted => modeACompleted && modeBCompleted;
}
