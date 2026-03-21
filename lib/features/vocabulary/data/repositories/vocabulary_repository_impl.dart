import 'package:vocab_review_app/features/vocabulary/data/datasources/vocabulary_remote_data_source.dart';
import 'package:vocab_review_app/features/vocabulary/domain/entities/word.dart';
import 'package:vocab_review_app/features/vocabulary/domain/repositories/vocabulary_repository.dart';

class VocabularyRepositoryImpl implements VocabularyRepository {
  VocabularyRepositoryImpl(this._remote);

  final VocabularyRemoteDataSource _remote;

  @override
  Future<List<Word>> fetchWords({required String sourceCode, required int limit, required int offset}) {
    return _remote.fetchWords(sourceCode: sourceCode, limit: limit, offset: offset);
  }
}
