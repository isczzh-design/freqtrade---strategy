import 'package:vocab_review_app/features/vocabulary/domain/entities/vocabulary_source.dart';

class VocabularySourceModel extends VocabularySource {
  const VocabularySourceModel({
    required super.id,
    required super.name,
    required super.code,
    required super.type,
    super.baseUrl,
    super.isEnabled,
  });
}
