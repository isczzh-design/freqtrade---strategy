import 'package:vocab_review_app/features/vocabulary/domain/entities/example_sentence.dart';

class Word {
  const Word({
    required this.id,
    required this.word,
    required this.chineseMeaning,
    required this.category,
    required this.sourceId,
    required this.exampleSentences,
    this.phonetic,
    this.audioUrl,
    this.difficulty,
  });

  final String id;
  final String word;
  final String chineseMeaning;
  final String? phonetic;
  final String? audioUrl;
  final String category;
  final int? difficulty;
  final String sourceId;
  final List<ExampleSentence> exampleSentences;

  ExampleSentence get primarySentence => exampleSentences.first;
}
