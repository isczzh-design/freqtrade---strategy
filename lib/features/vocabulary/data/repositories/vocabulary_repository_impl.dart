import 'package:vocab_review_app/features/vocabulary/data/datasources/vocabulary_local_data_source.dart';
import 'package:vocab_review_app/features/vocabulary/data/datasources/vocabulary_remote_data_source.dart';
import 'package:vocab_review_app/features/vocabulary/data/models/word_model.dart';
import 'package:vocab_review_app/features/vocabulary/domain/entities/word.dart';
import 'package:vocab_review_app/features/vocabulary/domain/repositories/vocabulary_repository.dart';

class VocabularyRepositoryImpl implements VocabularyRepository {
  VocabularyRepositoryImpl(this._remote, this._local);

  final VocabularyRemoteDataSource _remote;
  final VocabularyLocalDataSource _local;

  @override
  Future<void> ensureSeeded(String sourceCode) async {
    final exists = await _local.hasWords(sourceCode);
    if (exists) return;
    final remoteWords = await _remote.fetchWords(sourceCode: sourceCode, limit: 1000, offset: 0);
    await _local.replaceWords(sourceCode: sourceCode, words: remoteWords);
  }

  @override
  Future<List<Word>> fetchWords({required String sourceCode, required int limit, required int offset}) async {
    await ensureSeeded(sourceCode);
    final wordMaps = await _local.getWords(sourceCode);
    final paged = wordMaps.skip(offset).take(limit).toList();
    final ids = paged.map((e) => e['id'] as String).toList();
    final sentenceMaps = await _local.getExampleSentences(ids);
    final grouped = <String, List<Map<String, Object?>>>{};
    for (final sentence in sentenceMaps) {
      grouped.putIfAbsent(sentence['word_id'] as String, () => []).add(sentence);
    }
    return paged
        .map((wordMap) => WordModel.fromDb(
              wordMap: wordMap,
              sentenceMaps: grouped[wordMap['id'] as String] ?? const [],
            ))
        .toList();
  }
}
