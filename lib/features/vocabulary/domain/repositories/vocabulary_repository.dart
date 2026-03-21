import 'package:vocab_review_app/features/vocabulary/domain/entities/word.dart';

abstract class VocabularyRepository {
  Future<List<Word>> fetchWords({required String sourceCode, required int limit, required int offset});
  Future<void> ensureSeeded(String sourceCode);
}
