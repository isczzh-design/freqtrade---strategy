import 'package:vocab_review_app/features/settings/data/datasources/settings_local_data_source.dart';
import 'package:vocab_review_app/features/settings/data/models/app_settings_model.dart';
import 'package:vocab_review_app/features/settings/domain/entities/app_settings.dart';
import 'package:vocab_review_app/features/settings/domain/repositories/settings_repository.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  SettingsRepositoryImpl(this._local);

  final SettingsLocalDataSource _local;

  @override
  Future<AppSettings> getSettings() => _local.getSettings();

  @override
  Future<void> updateSettings(AppSettings settings) => _local.updateSettings(AppSettingsModel(
    id: settings.id,
    dailyNewWordCount: settings.dailyNewWordCount,
    selectedSourceCode: settings.selectedSourceCode,
    pronunciationType: settings.pronunciationType,
    showSentenceTranslation: settings.showSentenceTranslation,
    reviewFirstRequired: settings.reviewFirstRequired,
  ));
}
