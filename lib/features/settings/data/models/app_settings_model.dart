import 'package:vocab_review_app/features/settings/domain/entities/app_settings.dart';

class AppSettingsModel extends AppSettings {
  const AppSettingsModel({
    super.id,
    super.dailyNewWordCount,
    super.selectedSourceCode,
    super.pronunciationType,
    super.showSentenceTranslation,
    super.reviewFirstRequired,
  });

  Map<String, Object?> toMap() => {
        'id': id,
        'daily_new_word_count': dailyNewWordCount,
        'selected_source_code': selectedSourceCode,
        'pronunciation_type': pronunciationType,
        'show_sentence_translation': showSentenceTranslation ? 1 : 0,
        'review_first_required': reviewFirstRequired ? 1 : 0,
      };

  factory AppSettingsModel.fromMap(Map<String, Object?> map) {
    return AppSettingsModel(
      id: map['id'] as int? ?? 1,
      dailyNewWordCount: map['daily_new_word_count'] as int? ?? 10,
      selectedSourceCode: map['selected_source_code'] as String? ?? 'ielts',
      pronunciationType: map['pronunciation_type'] as String? ?? 'us',
      showSentenceTranslation: (map['show_sentence_translation'] as int? ?? 1) == 1,
      reviewFirstRequired: (map['review_first_required'] as int? ?? 1) == 1,
    );
  }
}
