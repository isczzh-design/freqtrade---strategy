import 'package:sqflite/sqflite.dart';
import 'package:vocab_review_app/core/database/app_database.dart';
import 'package:vocab_review_app/features/vocabulary/domain/entities/word.dart';

class VocabularyLocalDataSource {
  Future<Database> get _db async => AppDatabase.instance.database;

  Future<void> replaceWords({required String sourceCode, required List<Word> words}) async {
    final db = await _db;
    final batch = db.batch();
    batch.delete('example_sentences', where: 'word_id IN (SELECT id FROM words WHERE source_id = ?)', whereArgs: [sourceCode]);
    batch.delete('words', where: 'source_id = ?', whereArgs: [sourceCode]);
    for (final word in words) {
      batch.insert('words', {
        'id': word.id,
        'word': word.word,
        'chinese_meaning': word.chineseMeaning,
        'phonetic': word.phonetic,
        'audio_url': word.audioUrl,
        'category': word.category,
        'difficulty': word.difficulty,
        'source_id': word.sourceId,
      });
      for (final sentence in word.exampleSentences) {
        batch.insert('example_sentences', {
          'id': sentence.id,
          'word_id': word.id,
          'english_sentence': sentence.englishSentence,
          'chinese_translation': sentence.chineseTranslation,
          'target_word': sentence.targetWord,
          'sort_order': sentence.sortOrder,
        });
      }
    }
    await batch.commit(noResult: true);
  }

  Future<bool> hasWords(String sourceCode) async {
    final db = await _db;
    final result = await db.rawQuery('SELECT COUNT(*) AS cnt FROM words WHERE source_id = ?', [sourceCode]);
    return Sqflite.firstIntValue(result) != 0;
  }

  Future<List<Map<String, Object?>>> getWords(String sourceCode) async {
    final db = await _db;
    return db.query('words', where: 'source_id = ?', whereArgs: [sourceCode], orderBy: 'word ASC');
  }

  Future<List<Map<String, Object?>>> getExampleSentences(List<String> wordIds) async {
    if (wordIds.isEmpty) return [];
    final db = await _db;
    final placeholders = List.filled(wordIds.length, '?').join(',');
    return db.rawQuery(
      'SELECT * FROM example_sentences WHERE word_id IN ($placeholders) ORDER BY sort_order ASC',
      wordIds,
    );
  }
}
