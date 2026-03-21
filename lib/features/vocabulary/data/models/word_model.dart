import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:vocab_review_app/features/vocabulary/domain/entities/example_sentence.dart';
import 'package:vocab_review_app/features/vocabulary/domain/entities/word.dart';

class WordModel extends Word {
  const WordModel({
    required super.id,
    required super.word,
    required super.chineseMeaning,
    required super.category,
    required super.sourceId,
    required super.exampleSentences,
    super.phonetic,
    super.audioUrl,
    super.difficulty,
  });

  factory WordModel.fromJson(Map<String, dynamic> json) {
    return WordModel(
      id: json['id'] as String,
      word: json['word'] as String,
      chineseMeaning: json['chineseMeaning'] as String,
      phonetic: json['phonetic'] as String?,
      audioUrl: json['audioUrl'] as String?,
      category: json['category'] as String,
      difficulty: json['difficulty'] as int?,
      sourceId: json['sourceId'] as String,
      exampleSentences: (json['exampleSentences'] as List<dynamic>)
          .map((item) => ExampleSentence(
                id: item['id'] as String,
                wordId: json['id'] as String,
                englishSentence: item['englishSentence'] as String,
                chineseTranslation: item['chineseTranslation'] as String,
                targetWord: item['targetWord'] as String,
                sortOrder: item['sortOrder'] as int? ?? 0,
              ))
          .toList(),
    );
  }

  factory WordModel.fromDb({
    required Map<String, Object?> wordMap,
    required List<Map<String, Object?>> sentenceMaps,
  }) {
    return WordModel(
      id: wordMap['id'] as String,
      word: wordMap['word'] as String,
      chineseMeaning: wordMap['chinese_meaning'] as String,
      phonetic: wordMap['phonetic'] as String?,
      audioUrl: wordMap['audio_url'] as String?,
      category: wordMap['category'] as String,
      difficulty: wordMap['difficulty'] as int?,
      sourceId: wordMap['source_id'] as String,
      exampleSentences: sentenceMaps
          .map(
            (item) => ExampleSentence(
              id: item['id'] as String,
              wordId: item['word_id'] as String,
              englishSentence: item['english_sentence'] as String,
              chineseTranslation: item['chinese_translation'] as String,
              targetWord: item['target_word'] as String,
              sortOrder: item['sort_order'] as int? ?? 0,
            ),
          )
          .toList(),
    );
  }

  static Future<List<WordModel>> fromAsset(String assetPath) async {
    final raw = await rootBundle.loadString(assetPath);
    final list = jsonDecode(raw) as List<dynamic>;
    return list.map((item) => WordModel.fromJson(item as Map<String, dynamic>)).toList();
  }
}
