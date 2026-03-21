import 'package:vocab_review_app/features/settings/domain/entities/app_settings.dart';
import 'package:vocab_review_app/features/settings/domain/repositories/settings_repository.dart';
import 'package:vocab_review_app/features/vocabulary/domain/repositories/vocabulary_repository.dart';

class AppBootstrap {
  const AppBootstrap({
    required this.settingsRepository,
    required this.vocabularyRepository,
  });

  final SettingsRepository settingsRepository;
  final VocabularyRepository vocabularyRepository;

  Future<void> initialize() async {
    final AppSettings settings = await settingsRepository.getSettings();
    await vocabularyRepository.ensureSeeded('ielts');
    await vocabularyRepository.ensureSeeded('toefl');
    await vocabularyRepository.ensureSeeded(settings.selectedSourceCode);
  }
}
