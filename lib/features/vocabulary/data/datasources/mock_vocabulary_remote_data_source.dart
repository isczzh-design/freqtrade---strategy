import 'package:vocab_review_app/features/vocabulary/data/datasources/vocabulary_remote_data_source.dart';
import 'package:vocab_review_app/features/vocabulary/data/models/word_model.dart';
import 'package:vocab_review_app/features/vocabulary/domain/entities/word.dart';

class MockVocabularyRemoteDataSource implements VocabularyRemoteDataSource {
  @override
  Future<List<Word>> fetchWords({
    required String sourceCode,
    required int limit,
    required int offset,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    final path = sourceCode == 'toefl'
        ? 'lib/mock_data/toefl_words.json'
        : 'lib/mock_data/ielts_words.json';
    final words = await WordModel.fromAsset(path);
    final start = offset.clamp(0, words.length);
    final end = (offset + limit).clamp(0, words.length);
    return words.sublist(start, end);
  }
}
