class ExampleSentence {
  const ExampleSentence({
    required this.id,
    required this.wordId,
    required this.englishSentence,
    required this.chineseTranslation,
    required this.targetWord,
    this.sortOrder = 0,
  });

  final String id;
  final String wordId;
  final String englishSentence;
  final String chineseTranslation;
  final String targetWord;
  final int sortOrder;
}
