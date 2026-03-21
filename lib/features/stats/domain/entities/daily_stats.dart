class DailyStats {
  const DailyStats({
    required this.date,
    required this.reviewDueCount,
    required this.reviewCompletedCount,
    required this.newLearnedCount,
    required this.totalAnsweredCount,
    required this.totalCorrectCount,
    required this.totalWrongCount,
    required this.totalHintUsedCount,
    required this.studyDurationMs,
    required this.streakDays,
  });

  final String date;
  final int reviewDueCount;
  final int reviewCompletedCount;
  final int newLearnedCount;
  final int totalAnsweredCount;
  final int totalCorrectCount;
  final int totalWrongCount;
  final int totalHintUsedCount;
  final int studyDurationMs;
  final int streakDays;

  double get dailyAccuracy => totalAnsweredCount == 0 ? 0 : totalCorrectCount / totalAnsweredCount;
}
