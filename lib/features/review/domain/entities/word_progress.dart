class WordProgress {
  const WordProgress({
    required this.wordId,
    this.firstLearnedAt,
    this.lastReviewedAt,
    this.currentStage = 0,
    this.totalReviewCount = 0,
    this.totalCorrectCount = 0,
    this.totalWrongCount = 0,
    this.totalHintUsedCount = 0,
    this.masteryStatus = 'new',
  });

  final String wordId;
  final String? firstLearnedAt;
  final String? lastReviewedAt;
  final int currentStage;
  final int totalReviewCount;
  final int totalCorrectCount;
  final int totalWrongCount;
  final int totalHintUsedCount;
  final String masteryStatus;

  double get accuracyRate {
    final total = totalCorrectCount + totalWrongCount;
    return total == 0 ? 0 : totalCorrectCount / total;
  }
}
