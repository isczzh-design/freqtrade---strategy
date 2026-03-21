class AppSettings {
  const AppSettings({
    this.id = 1,
    this.dailyNewWordCount = 10,
    this.selectedSourceCode = 'ielts',
    this.pronunciationType = 'us',
    this.showSentenceTranslation = true,
    this.reviewFirstRequired = true,
  });

  final int id;
  final int dailyNewWordCount;
  final String selectedSourceCode;
  final String pronunciationType;
  final bool showSentenceTranslation;
  final bool reviewFirstRequired;

  AppSettings copyWith({
    int? dailyNewWordCount,
    String? selectedSourceCode,
    String? pronunciationType,
    bool? showSentenceTranslation,
    bool? reviewFirstRequired,
  }) {
    return AppSettings(
      id: id,
      dailyNewWordCount: dailyNewWordCount ?? this.dailyNewWordCount,
      selectedSourceCode: selectedSourceCode ?? this.selectedSourceCode,
      pronunciationType: pronunciationType ?? this.pronunciationType,
      showSentenceTranslation: showSentenceTranslation ?? this.showSentenceTranslation,
      reviewFirstRequired: reviewFirstRequired ?? this.reviewFirstRequired,
    );
  }
}
