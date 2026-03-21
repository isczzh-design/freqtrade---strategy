import 'package:vocab_review_app/features/vocabulary/domain/entities/word.dart';

abstract class VocabularyRemoteDataSource {
  Future<List<Word>> fetchWords({
    required String sourceCode,
    required int limit,
    required int offset,
  });
}
